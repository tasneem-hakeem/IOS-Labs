//
//  ViewController.m
//  ios-proj1
//
//  Created by Tasneem Hakeem on 31/03/2026.
//

#import "ViewController.h"

@interface ViewController ()
@property (weak, nonatomic) IBOutlet UITextField *inputTextField;
- (IBAction)showText:(UIButton *)sender;
@property (weak, nonatomic) IBOutlet UILabel *textLabel;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (IBAction)showText:(UIButton *)sender {
    NSString *inputText = self.inputTextField.text;
    
    self.textLabel.text = inputText;
    
}
@end
