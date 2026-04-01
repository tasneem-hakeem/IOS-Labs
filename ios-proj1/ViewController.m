//
//  ViewController.m
//  ios-proj1
//
//  Created by Tasneem Hakeem on 31/03/2026.
//

#import "ViewController.h"

@interface ViewController ()
@property (weak, nonatomic) IBOutlet UILabel *outputTextField;
@property (weak, nonatomic) IBOutlet UITextField *inputTextField;
- (IBAction)isTextButton:(UIButton *)sender;
- (IBAction)isNumberButton:(UIButton *)sender;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (IBAction)isNumberButton:(UIButton *)sender {
    NSString *input = self.inputTextField.text;
    
    NSNumberFormatter *formatter = [NSNumberFormatter new];
        NSNumber *number = [formatter numberFromString:input];
    
    if(input.length == 0) {
        self.outputTextField.text = @"Enter anything";
        return;
    }
    
    if (number != nil) {
        self.outputTextField.text = [NSString stringWithFormat:@"Yes '%@' is a number", input];
            
        } else {
            self.outputTextField.text = [NSString stringWithFormat:@"No '%@' is a text", input];
        }
}

- (IBAction)isTextButton:(UIButton *)sender {
    NSString *input = self.inputTextField.text;
    
    NSNumberFormatter *formatter = [NSNumberFormatter new];
        NSNumber *number = [formatter numberFromString:input];
    
    if(input.length == 0) {
        self.outputTextField.text = @"Enter anything";
        return;
    }
    
    if (number == nil) {
            self.outputTextField.text = [NSString stringWithFormat:@"Yes '%@' is a Text", input];
        } else {
            self.outputTextField.text = [NSString stringWithFormat:@"No '%@' is a Number", input];
        }
}
@end
