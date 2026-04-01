//
//  ViewController.m
//  ios-proj1
//
//  Created by Tasneem Hakeem on 31/03/2026.
//

#import "ViewController.h"

@interface ViewController ()
- (IBAction)addButton:(UIButton *)sender;
@property (weak, nonatomic) IBOutlet UITextField *secondNumberField;
@property (weak, nonatomic) IBOutlet UITextField *firstNumberField;
@property (weak, nonatomic) IBOutlet UILabel *resultLabel;

@end

@implementation ViewController
- (IBAction)multiplyButton:(UIButton *)sender {
    [self showResult:[self firstNumber] * [self secondNumber]];
}
- (IBAction)divideButton:(UIButton *)sender {
    if ([self secondNumber] == 0) {
        self.resultLabel.text = @"Error: Cannot divide by zero";
        return;
    }
    [self showResult:[self firstNumber] / [self secondNumber]];
}
- (IBAction)subtractButton:(UIButton *)sender {
    [self showResult:[self firstNumber] - [self secondNumber]];
}
- (IBAction)addButton:(UIButton *)sender {
    [self showResult:[self firstNumber] + [self secondNumber]];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (double)firstNumber {
    return [self.firstNumberField.text doubleValue];
}

- (double)secondNumber {
    return [self.secondNumberField.text doubleValue];
}

- (void)showResult:(double)result {
    self.resultLabel.text = [NSString stringWithFormat:@"%.4g", result];
}

@end
