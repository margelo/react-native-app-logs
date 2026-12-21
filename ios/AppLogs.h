
#ifdef RCT_NEW_ARCH_ENABLED
// A SwiftPM build exposes the codegen header only as <RNAppLogsSpec/RNAppLogsSpec.h>.
#if __has_include("RNAppLogsSpec.h")
#import "RNAppLogsSpec.h"
#else
#import <RNAppLogsSpec/RNAppLogsSpec.h>
#endif
#endif

#import <React/RCTEventEmitter.h>

@interface AppLogs : RCTEventEmitter
- (void)sendEvent:(NSString *)name body:(id)body;
@end
