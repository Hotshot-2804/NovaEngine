#import "../Engine/Core/NovaApplication.h"

int main(int argc, const char *argv[])
{
    (void)argc;
    (void)argv;

    @autoreleasepool
    {
        NovaApplication *application =
            [[NovaApplication alloc] init];

        [application run];
    }

    return 0;
}