//
//  YYTextVerticalCenterExample.m
//  YYTextDemo
//
//  Reproduces: https://github.com/ibireme/YYText/issues/773
//  iOS 11+ 纯中文 YYTextVerticalAlignmentCenter 上下居中偏差
//

#import "YYTextVerticalCenterExample.h"
#import "YYText.h"
#import "UIView+YYAdd.h"

static const CGFloat kSampleHeight = 72.0;
static const CGFloat kSampleFontSize = 28.0;

@implementation YYTextVerticalCenterExample

- (void)viewDidLoad {
    [super viewDidLoad];
    self.edgesForExtendedLayout = UIRectEdgeNone;
    if (@available(iOS 13.0, *)) {
        self.view.backgroundColor = [UIColor systemBackgroundColor];
    } else {
        self.view.backgroundColor = [UIColor whiteColor];
    }
    
    UIScrollView *scroll = [UIScrollView new];
    scroll.frame = self.view.bounds;
    scroll.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:scroll];
    
    CGFloat padding = 16;
    CGFloat width = self.view.bounds.size.width - padding * 2;
    CGFloat top = 16;
    
    UILabel *tip = [UILabel new];
    tip.numberOfLines = 0;
    tip.font = [UIFont systemFontOfSize:13];
    if (@available(iOS 13.0, *)) {
        tip.textColor = [UIColor secondaryLabelColor];
    } else {
        tip.textColor = [UIColor grayColor];
    }
    tip.text = @"Issue #773：纯中文 + YYTextVerticalAlignmentCenter 在 iOS 11+ 上下会偏；混入英文/空格后往往正常。红线是容器垂直中线，便于对比。";
    tip.frame = CGRectMake(padding, top, width, 0);
    [tip sizeToFit];
    tip.width = width;
    [scroll addSubview:tip];
    top = tip.bottom + 20;
    
    // 1) 纯中文 —— 预期可见偏移
    top = [self addSectionTitle:@"1. 纯中文（易复现偏差）"
                         scroll:scroll padding:padding width:width top:top];
    top = [self addSampleRowWithText:@"上下居中会有偏差"
                          title:@"YYLabel"
                       useYYLabel:YES
                           scroll:scroll padding:padding width:width top:top];
    top = [self addSampleRowWithText:@"上下居中会有偏差"
                          title:@"UILabel"
                       useYYLabel:NO
                           scroll:scroll padding:padding width:width top:top + 8];
    
    top += 24;
    
    // 2) 中文 + 空格 —— issue 里说会正常
    top = [self addSectionTitle:@"2. 中文 + 尾部空格（对照）"
                         scroll:scroll padding:padding width:width top:top];
    top = [self addSampleRowWithText:@"上下居中会有偏差 "
                          title:@"YYLabel"
                       useYYLabel:YES
                           scroll:scroll padding:padding width:width top:top];
    
    top += 24;
    
    // 3) 中英混排 —— issue 里说会正常
    top = [self addSectionTitle:@"3. 中英混排（对照）"
                         scroll:scroll padding:padding width:width top:top];
    top = [self addSampleRowWithText:@"上下居中 Center"
                          title:@"YYLabel"
                       useYYLabel:YES
                           scroll:scroll padding:padding width:width top:top];
    
    top += 24;
    
    // 4) 多行纯中文
    top = [self addSectionTitle:@"4. 多行纯中文"
                         scroll:scroll padding:padding width:width top:top];
    top = [self addMultilineSampleInScroll:scroll padding:padding width:width top:top];
    
    scroll.contentSize = CGSizeMake(self.view.bounds.size.width, top + 40);
}

- (CGFloat)addSectionTitle:(NSString *)title
                    scroll:(UIScrollView *)scroll
                   padding:(CGFloat)padding
                     width:(CGFloat)width
                       top:(CGFloat)top {
    UILabel *label = [UILabel new];
    label.font = [UIFont boldSystemFontOfSize:15];
    if (@available(iOS 13.0, *)) {
        label.textColor = [UIColor labelColor];
    } else {
        label.textColor = [UIColor blackColor];
    }
    label.text = title;
    label.frame = CGRectMake(padding, top, width, 22);
    [scroll addSubview:label];
    return label.bottom + 8;
}

- (CGFloat)addSampleRowWithText:(NSString *)text
                          title:(NSString *)title
                     useYYLabel:(BOOL)useYYLabel
                         scroll:(UIScrollView *)scroll
                        padding:(CGFloat)padding
                          width:(CGFloat)width
                            top:(CGFloat)top {
    UILabel *caption = [UILabel new];
    caption.font = [UIFont systemFontOfSize:12];
    if (@available(iOS 13.0, *)) {
        caption.textColor = [UIColor tertiaryLabelColor];
    } else {
        caption.textColor = [UIColor lightGrayColor];
    }
    caption.text = title;
    caption.frame = CGRectMake(padding, top, width, 18);
    [scroll addSubview:caption];
    top = caption.bottom + 4;
    
    UIView *box = [[UIView alloc] initWithFrame:CGRectMake(padding, top, width, kSampleHeight)];
    if (@available(iOS 13.0, *)) {
        box.backgroundColor = [UIColor secondarySystemBackgroundColor];
    } else {
        box.backgroundColor = [UIColor colorWithWhite:0.93 alpha:1];
    }
    box.layer.cornerRadius = 8;
    box.clipsToBounds = YES;
    [scroll addSubview:box];
    
    UIFont *font = [UIFont systemFontOfSize:kSampleFontSize];
    if (useYYLabel) {
        YYLabel *label = [YYLabel new];
        label.frame = box.bounds;
        label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        label.text = text;
        label.font = font;
        if (@available(iOS 13.0, *)) {
            label.textColor = [UIColor labelColor];
        } else {
            label.textColor = [UIColor blackColor];
        }
        label.textAlignment = NSTextAlignmentCenter;
        label.textVerticalAlignment = YYTextVerticalAlignmentCenter;
        label.numberOfLines = 1;
        [box addSubview:label];
        
        // 展示 typographic metrics，方便确认 descent 是否异常
        YYTextContainer *container = [YYTextContainer containerWithSize:box.bounds.size];
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc] initWithString:text];
        attr.yy_font = font;
        YYTextLayout *layout = [YYTextLayout layoutWithContainer:container text:attr];
        YYTextLine *line = layout.lines.firstObject;
        if (line) {
            caption.text = [NSString stringWithFormat:@"%@  ascent=%.1f descent=%.1f boundingH=%.1f",
                            title, line.ascent, line.descent, layout.textBoundingSize.height];
        }
    } else {
        UILabel *label = [UILabel new];
        label.frame = box.bounds;
        label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        label.text = text;
        label.font = font;
        if (@available(iOS 13.0, *)) {
            label.textColor = [UIColor labelColor];
        } else {
            label.textColor = [UIColor blackColor];
        }
        label.textAlignment = NSTextAlignmentCenter;
        [box addSubview:label];
    }
    
    // 垂直中线
    UIView *midLine = [[UIView alloc] initWithFrame:CGRectMake(0, floor((kSampleHeight - 1) / 2.0), width, 1)];
    midLine.backgroundColor = [[UIColor redColor] colorWithAlphaComponent:0.55];
    midLine.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [box addSubview:midLine];
    
    return box.bottom;
}

- (CGFloat)addMultilineSampleInScroll:(UIScrollView *)scroll
                              padding:(CGFloat)padding
                                width:(CGFloat)width
                                  top:(CGFloat)top {
    UIView *box = [[UIView alloc] initWithFrame:CGRectMake(padding, top, width, 120)];
    if (@available(iOS 13.0, *)) {
        box.backgroundColor = [UIColor secondarySystemBackgroundColor];
    } else {
        box.backgroundColor = [UIColor colorWithWhite:0.93 alpha:1];
    }
    box.layer.cornerRadius = 8;
    box.clipsToBounds = YES;
    [scroll addSubview:box];
    
    YYLabel *label = [YYLabel new];
    label.frame = box.bounds;
    label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    label.text = @"第一行纯中文\n第二行上下居中";
    label.font = [UIFont systemFontOfSize:22];
    if (@available(iOS 13.0, *)) {
        label.textColor = [UIColor labelColor];
    } else {
        label.textColor = [UIColor blackColor];
    }
    label.textAlignment = NSTextAlignmentCenter;
    label.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    label.numberOfLines = 0;
    [box addSubview:label];
    
    UIView *midLine = [[UIView alloc] initWithFrame:CGRectMake(0, floor((120 - 1) / 2.0), width, 1)];
    midLine.backgroundColor = [[UIColor redColor] colorWithAlphaComponent:0.55];
    midLine.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [box addSubview:midLine];
    
    return box.bottom;
}

@end
