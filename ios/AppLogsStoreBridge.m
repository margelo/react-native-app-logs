#import "AppLogsStoreBridge.h"

#ifdef SWIFT_PACKAGE
@import react_native_app_logs;
#elif __has_include("react_native_app_logs-Swift.h")
#import "react_native_app_logs-Swift.h"
#else
#import <react_native_app_logs/react_native_app_logs-Swift.h>
#endif

@implementation AppLogsStoreBridge {
  OSLogStoreHelper *helper;
}

- (instancetype)initOnNewLogs:(void (^)(NSArray<NSDictionary *> *))onNewLogs
{
  self = [super init];
  if (self) {
    helper = [[OSLogStoreHelper alloc] initOnNewLogs:onNewLogs];
  }
  return self;
}

- (void)setAppGroupName:(NSString *)appGroupName
{
  [helper setAppGroupName:appGroupName];
}

- (void)getNewLogsSince:(NSDate *)startTime
{
  [helper getNewLogsSince:startTime];
}

@end
