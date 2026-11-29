#import <Cocoa/Cocoa.h>
#import <Metal/Metal.h>

@interface NovaAppDelegate : NSObject <NSApplicationDelegate>
@property(nonatomic, strong) NSWindow *window;
@end

@implementation NovaAppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)notification
{
    (void)notification;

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
    [self.window makeKeyAndOrderFront:nil];

    id<MTLDevice> device = MTLCreateSystemDefaultDevice();

    if (device)
    {
        NSLog(@"Nova Engine: Metal device initialized: %@",
              [device name]);
    }
    else
    {
        NSLog(@"Nova Engine: Metal is unavailable.");
    }

    [NSApp activateIgnoringOtherApps:YES];
}

- (BOOL)applicationShouldTerminateAfterLastWindowClosed:
    (NSApplication *)sender
{
    (void)sender;
    return YES;
}

@end

int main(int argc, const char *argv[])
{
    (void)argc;
    (void)argv;

    @autoreleasepool
    {
        NSApplication *application = [NSApplication sharedApplication];

        [application setActivationPolicy:NSApplicationActivationPolicyRegular];

        NovaAppDelegate *delegate = [[NovaAppDelegate alloc] init];
        [application setDelegate:delegate];

        [application run];
    }

    return 0;
}