#import "CSFollowPublicAccountViewController.h"
#import "CSSettingTableViewCell.h"

@interface CSFollowPublicAccountViewController ()
@property (nonatomic, strong) NSArray<CSSettingSection *> *sections;
@end

@implementation CSFollowPublicAccountViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 设置标题
    self.title = @"关注公众号";
    
    // 设置表格样式
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.tableView.separatorInset = UIEdgeInsetsMake(0, 54, 0, 0);
    self.tableView.backgroundColor = [UIColor systemGroupedBackgroundColor];
    
    // 注册设置单元格
    [CSSettingTableViewCell registerToTableView:self.tableView];
    
    // 设置数据
    [self setupData];
}

- (void)setupData {
    // 创建关注公众号选项
    CSSettingItem *followItem = [CSSettingItem itemWithTitle:@"微信扫码关注" 
                                                   iconName:@"qrcode" 
                                                  iconColor:[UIColor systemGreenColor] 
                                                    detail:@"扫描二维码关注我们"];
    
    CSSettingItem *officialWebsiteItem = [CSSettingItem itemWithTitle:@"访问官网"
                                                             iconName:@"safari"
                                                            iconColor:[UIColor systemBlueColor]
                                                              detail:@"了解更多精彩内容"];
    
    // 创建分组
    CSSettingSection *followSection = [CSSettingSection sectionWithHeader:@"关注我们" 
                                                                  items:@[followItem, officialWebsiteItem]];
    
    // 添加到分组数组
    self.sections = @[followSection];
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sections.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sections[section].items.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    CSSettingTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:[CSSettingTableViewCell reuseIdentifier]];
    
    // 获取当前项数据并配置cell
    CSSettingItem *item = self.sections[indexPath.section].items[indexPath.row];
    [cell configureWithItem:item];
    
    return cell;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.sections[section].header;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == 0) {
        return @"感谢您的使用！关注我们获取最新动态和更多功能。";
    }
    return nil;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    // 获取点击的item
    CSSettingItem *item = self.sections[indexPath.section].items[indexPath.row];
    
    // 处理点击事件
    if ([item.title isEqualToString:@"微信扫码关注"]) {
        [self showQRCodeAlert];
    } else if ([item.title isEqualToString:@"访问官网"]) {
        [self openOfficialWebsite];
    }
}

- (void)showQRCodeAlert {
    // 显示二维码提示对话框
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"关注公众号"
                                                                             message:@"请打开微信，使用扫一扫功能，扫描下方二维码关注我们的公众号：\n\n[在此处放置公众号二维码图片]"
                                                                      preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"好的"
                                                      style:UIAlertActionStyleDefault
                                                    handler:nil];
    
    [alertController addAction:okAction];
    
    [self presentViewController:alertController animated:YES completion:nil];
}

- (void)openOfficialWebsite {
    // 打开官方网站
    NSURL *websiteURL = [NSURL URLWithString:@"https://example.com"];
    if (websiteURL) {
        [[UIApplication sharedApplication] openURL:websiteURL options:@{} completionHandler:nil];
    }
}

@end
