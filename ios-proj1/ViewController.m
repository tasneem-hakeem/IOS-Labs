//
//  ViewController.m
//  ios-proj1
//
//  Created by Tasneem Hakeem on 31/03/2026.
//

#import "ViewController.h"

@interface ViewController ()
@property (weak, nonatomic) IBOutlet UILabel *nameLabel;
- (IBAction)Next:(UIButton *)sender;
- (IBAction)previous:(UIButton *)sender;
@property NSArray * names;
@property NSInteger idx;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.names = @[@"1- Tasneem", @"2- Mohamed", @"3- Hend",@"4- Fatema", @"5- Esraa"];
    self.idx = 0;
    self.nameLabel.text = self.names[0];
}

- (void) updateName{
    self.nameLabel.text = self.names[self.idx];
}

- (IBAction)previous:(UIButton *)sender {
    if(self.idx == 0)
        self.idx = self.names.count - 1;
    else
        self.idx--;
    [self updateName];
    
}

- (IBAction)Next:(UIButton *)sender {
    if(self.idx == self.names.count - 1)
        self.idx = 0;
    else
        self.idx++;
    [self updateName];
}
@end
