#import <MetalKit/MetalKit.h>

@interface NovaRenderer : NSObject <MTKViewDelegate>

- (instancetype)initWithDevice:(id<MTLDevice>)device;

@end