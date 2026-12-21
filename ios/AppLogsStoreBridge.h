#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Wraps the Swift OSLogStoreHelper for AppLogs.mm. A SwiftPM build exposes it only through @import, which Objective-C++ cannot use.
@interface AppLogsStoreBridge : NSObject
- (instancetype)initOnNewLogs:(void (^)(NSArray<NSDictionary *> *logs))onNewLogs NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
- (void)setAppGroupName:(NSString *)appGroupName;
- (void)getNewLogsSince:(NSDate *)startTime;
@end

NS_ASSUME_NONNULL_END
