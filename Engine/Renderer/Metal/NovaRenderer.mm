#import "NovaRenderer.h"

@interface NovaRenderer ()

@property(nonatomic, strong) id<MTLDevice> device;
@property(nonatomic, strong) id<MTLCommandQueue> commandQueue;
@property(nonatomic, strong) id<MTLRenderPipelineState> pipelineState;

@end

@implementation NovaRenderer

- (instancetype)initWithDevice:(id<MTLDevice>)device
{
    self = [super init];

    if (self)
    {
        self.device = device;
        self.commandQueue = [device newCommandQueue];

        const char *shaderSourceText = R"METAL(
#include <metal_stdlib>
using namespace metal;

struct VertexOut
{
    float4 position [[position]];
};

vertex VertexOut vertex_main(uint vertexID [[vertex_id]])
{
    float2 positions[3] =
    {
        float2( 0.0,  0.5),
        float2(-0.5, -0.5),
        float2( 0.5, -0.5)
    };

    VertexOut out;
    out.position = float4(positions[vertexID], 0.0, 1.0);

    return out;
}

fragment float4 fragment_main()
{
    return float4(0.1, 0.8, 1.0, 1.0);
}
)METAL";

        NSString *shaderSource =
            [NSString stringWithUTF8String:shaderSourceText];

        NSError *error = nil;

        id<MTLLibrary> library =
            [device newLibraryWithSource:shaderSource
                               options:nil
                                 error:&error];

        if (!library)
        {
            NSLog(@"Nova Engine: Shader compilation failed: %@",
                  error);
            return nil;
        }

        id<MTLFunction> vertexFunction =
            [library newFunctionWithName:@"vertex_main"];

        id<MTLFunction> fragmentFunction =
            [library newFunctionWithName:@"fragment_main"];

        MTLRenderPipelineDescriptor *pipelineDescriptor =
            [[MTLRenderPipelineDescriptor alloc] init];

        pipelineDescriptor.vertexFunction = vertexFunction;
        pipelineDescriptor.fragmentFunction = fragmentFunction;

        pipelineDescriptor.colorAttachments[0].pixelFormat =
            MTLPixelFormatBGRA8Unorm;

        self.pipelineState =
            [device newRenderPipelineStateWithDescriptor:pipelineDescriptor
                                                 error:&error];

        if (!self.pipelineState)
        {
            NSLog(@"Nova Engine: Pipeline creation failed: %@",
                  error);
            return nil;
        }

        NSLog(@"Nova Engine: Renderer initialized.");
    }

    return self;
}

- (void)drawInMTKView:(MTKView *)view
{
    MTLRenderPassDescriptor *renderPassDescriptor =
        view.currentRenderPassDescriptor;

    id<MTLCommandBuffer> commandBuffer =
        [self.commandQueue commandBuffer];

    if (!renderPassDescriptor || !commandBuffer)
        return;

    renderPassDescriptor.colorAttachments[0].clearColor =
        MTLClearColorMake(0.05, 0.05, 0.08, 1.0);

    renderPassDescriptor.colorAttachments[0].loadAction =
        MTLLoadActionClear;

    renderPassDescriptor.colorAttachments[0].storeAction =
        MTLStoreActionStore;

    id<MTLRenderCommandEncoder> encoder =
        [commandBuffer renderCommandEncoderWithDescriptor:
            renderPassDescriptor];

    [encoder setRenderPipelineState:self.pipelineState];

    [encoder drawPrimitives:MTLPrimitiveTypeTriangle
                vertexStart:0
                vertexCount:3];

    [encoder endEncoding];

    id<MTLDrawable> drawable = view.currentDrawable;

    if (drawable)
        [commandBuffer presentDrawable:drawable];

    [commandBuffer commit];
}

- (void)mtkView:(MTKView *)view
    drawableSizeWillChange:(CGSize)size
{
    (void)view;
    (void)size;
}

@end