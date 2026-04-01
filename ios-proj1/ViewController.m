//
//  ViewController.m
//  ios-proj1
//
//  Created by Tasneem Hakeem on 31/03/2026.
//

#import "ViewController.h"

@interface ViewController ()
- (IBAction)showName:(UIButton *)sender;
@property (weak, nonatomic) IBOutlet UILabel *nameLabel;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (IBAction)showName:(UIButton *)sender {
    _nameLabel.text = @"Tasneem";
}
@end
