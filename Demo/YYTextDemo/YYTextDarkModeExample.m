//
//  YYTextDarkModeExample.m
//  YYTextDemo
//
//  Copyright (c) 2026.
//

#import "YYTextDarkModeExample.h"
#import "YYText.h"
#import "UIView+YYAdd.h"

@interface YYTextDarkModeExample ()
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) YYLabel *label;
@property (nonatomic, strong) YYTextView *textView;
@property (nonatomic, strong) UILabel *tipLabel;
@end

@implementation YYTextDarkModeExample

- (void)viewDidLoad {
    [super viewDidLoad];
    self.edgesForExtendedLayout = UIRectEdgeNone;
    
    if (@available(iOS 13.0, *)) {
        self.view.backgroundColor = [UIColor systemBackgroundColor];
    } else {
        self.view.backgroundColor = [UIColor whiteColor];
    }
    
    self.navigationItem.rightBarButtonItem =
    [[UIBarButtonItem alloc] initWithTitle:@"Toggle"
                                     style:UIBarButtonItemStylePlain
                                    target:self
                                    action:@selector(toggleAppearance)];
    
    _scrollView = [UIScrollView new];
    _scrollView.frame = self.view.bounds;
    _scrollView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_scrollView];
    
    CGFloat padding = 16;
    CGFloat width = self.view.bounds.size.width - padding * 2;
    CGFloat top = 20;
    
    _tipLabel = [UILabel new];
    _tipLabel.numberOfLines = 0;
    _tipLabel.font = [UIFont systemFontOfSize:13];
    if (@available(iOS 13.0, *)) {
        _tipLabel.textColor = [UIColor secondaryLabelColor];
    } else {
        _tipLabel.textColor = [UIColor grayColor];
    }
    _tipLabel.text = @"使用系统动态色。切换外观：模拟器 Features → Toggle Appearance（⌘⇧A），或点右上角 Toggle。";
    _tipLabel.frame = CGRectMake(padding, top, width, 0);
    [_tipLabel sizeToFit];
    _tipLabel.width = width;
    [_scrollView addSubview:_tipLabel];
    top = _tipLabel.bottom + 20;
    
    NSMutableAttributedString *text = [NSMutableAttributedString new];
    {
        NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:@"YYLabel 动态色\n"];
        one.yy_font = [UIFont boldSystemFontOfSize:22];
        if (@available(iOS 13.0, *)) {
            one.yy_color = [UIColor labelColor];
        } else {
            one.yy_color = [UIColor blackColor];
        }
        [text appendAttributedString:one];
    }
    {
        NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:@"主文字 labelColor，切换暗黑后应自动变色。\n"];
        one.yy_font = [UIFont systemFontOfSize:16];
        if (@available(iOS 13.0, *)) {
            one.yy_color = [UIColor labelColor];
        } else {
            one.yy_color = [UIColor blackColor];
        }
        one.yy_lineSpacing = 4;
        [text appendAttributedString:one];
    }
    {
        NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:@"次要文字 secondaryLabelColor\n"];
        one.yy_font = [UIFont systemFontOfSize:15];
        if (@available(iOS 13.0, *)) {
            one.yy_color = [UIColor secondaryLabelColor];
        } else {
            one.yy_color = [UIColor grayColor];
        }
        [text appendAttributedString:one];
    }
    {
        NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:@"链接色 systemBlueColor  "];
        one.yy_font = [UIFont systemFontOfSize:15];
        if (@available(iOS 13.0, *)) {
            one.yy_color = [UIColor systemBlueColor];
        } else {
            one.yy_color = [UIColor blueColor];
        }
        [text appendAttributedString:one];
    }
    {
        NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:@"强调色 systemOrangeColor"];
        one.yy_font = [UIFont systemFontOfSize:15];
        if (@available(iOS 13.0, *)) {
            one.yy_color = [UIColor systemOrangeColor];
        } else {
            one.yy_color = [UIColor orangeColor];
        }
        [text appendAttributedString:one];
    }
    
    _label = [YYLabel new];
    _label.numberOfLines = 0;
    _label.attributedText = text;
    _label.frame = CGRectMake(padding, top, width, 1);
    _label.preferredMaxLayoutWidth = width;
    CGSize labelSize = [_label sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
    _label.size = labelSize;
    [_scrollView addSubview:_label];
    top = _label.bottom + 24;
    
    NSMutableAttributedString *editText = [[NSMutableAttributedString alloc] initWithString:@"YYTextView 动态色\n试试编辑这段文字，然后切换暗黑模式。"];
    editText.yy_font = [UIFont systemFontOfSize:16];
    editText.yy_lineSpacing = 6;
    if (@available(iOS 13.0, *)) {
        editText.yy_color = [UIColor labelColor];
        [editText yy_setColor:[UIColor systemTealColor] range:NSMakeRange(0, 10)];
    } else {
        editText.yy_color = [UIColor blackColor];
        [editText yy_setColor:[UIColor colorWithRed:0 green:0.5 blue:0.5 alpha:1] range:NSMakeRange(0, 10)];
    }
    
    _textView = [YYTextView new];
    _textView.attributedText = editText;
    if (@available(iOS 13.0, *)) {
        _textView.backgroundColor = [UIColor secondarySystemBackgroundColor];
        _textView.placeholderTextColor = [UIColor placeholderTextColor];
    } else {
        _textView.backgroundColor = [UIColor colorWithWhite:0.95 alpha:1];
    }
    _textView.placeholderText = @"placeholderTextColor";
    _textView.textContainerInset = UIEdgeInsetsMake(12, 12, 12, 12);
    _textView.frame = CGRectMake(padding, top, width, 160);
    _textView.layer.cornerRadius = 10;
    _textView.clipsToBounds = YES;
    [_scrollView addSubview:_textView];
    top = _textView.bottom + 40;
    
    _scrollView.contentSize = CGSizeMake(self.view.bounds.size.width, top);
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat padding = 16;
    CGFloat width = self.view.bounds.size.width - padding * 2;
    _tipLabel.width = width;
    [_tipLabel sizeToFit];
    _tipLabel.width = width;
    
    CGFloat top = 20;
    _tipLabel.frame = CGRectMake(padding, top, width, _tipLabel.height);
    top = _tipLabel.bottom + 20;
    
    _label.preferredMaxLayoutWidth = width;
    CGSize labelSize = [_label sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
    _label.frame = CGRectMake(padding, top, width, labelSize.height);
    top = _label.bottom + 24;
    
    _textView.frame = CGRectMake(padding, top, width, 160);
    top = _textView.bottom + 40;
    _scrollView.contentSize = CGSizeMake(self.view.bounds.size.width, top);
}

- (void)toggleAppearance {
    if (@available(iOS 13.0, *)) {
        if (self.overrideUserInterfaceStyle == UIUserInterfaceStyleDark) {
            self.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        } else if (self.overrideUserInterfaceStyle == UIUserInterfaceStyleLight) {
            self.overrideUserInterfaceStyle = UIUserInterfaceStyleUnspecified;
        } else {
            BOOL isDark = self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
            self.overrideUserInterfaceStyle = isDark ? UIUserInterfaceStyleLight : UIUserInterfaceStyleDark;
        }
    }
}

@end
