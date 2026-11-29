#import "NovaApplication.h"
#import "../Renderer/Metal/NovaRenderer.h"
#import <MetalKit/MetalKit.h>

@interface NovaApplication () <NSApplicationDelegate>

@property(nonatomic, strong) NSWindow *window;
@property(nonatomic, strong) NovaRenderer *renderer;

@end

@implementation NovaApplication

- (void)run
{
    NSApplication *application = [NSApplication sharedApplication];

    [application setActivationPolicy:
        NSApplicationActivationPolicyRegular];

    [application setDelegate:self];

    [application run];
}

- (void)applicationDidFinishLaunching:(NSNotification *)notification
{
    (void)notification;

    id<MTLDevice> device = MTLCreateSystemDefaultDevice();

    if (!device)
    {
        NSLog(@"Nova Engine: Metal is unavailable.");
        return;
    }

    NSLog(@"Nova Engine: GPU: %@", [device name]);

    NSRect frame = NSMakeRect(0, 0, 1280, 720);

    self.window = [[NSWindow alloc]
        initWithContentRect:frame
                  styleMask:NSWindowStyleMaskTitled |
                           NSWindowStyleMaskClosable |
                           NSWindowStyleMaskMiniaturizable |
                           NSWindowStyleMaskResizable
                    backing:NSBackingStoreBuffered
                      defer:NO];

    [self.window setTitle:@"Nova Engine"];
    [self.window center];

    MTKView *metalView =
        [[MTKView alloc] initWithFrame:frame device:device];

    metalView.colorPixelFormat = MTLPixelFormatBGRA8Unorm;
    metalView.clearColor = MTLClearColorMake(0.05, 0.05, 0.08, 1.0);
    metalView.preferredFramesPerSecond = 60;

    self.renderer = [[NovaRenderer alloc] initWithDevice:device];

    if (!self.renderer)
    {
        NSLog(@"Nova Engine: Renderer initialization failed.");
        return;
    }

    metalView.delegate = self.renderer;

    [self.window setContentView:metalView];
    [self.window makeKeyAndOrderFront:nil];

    [NSApp activateIgnoringOtherApps:YES];

    NSLog(@"Nova Engine: Application started.");
}

- (BOOL)applicationShouldTerminateAfterLastWindowClosed:
    (NSApplication *)sender
{
    (void)sender;
    return YES;
}

@end