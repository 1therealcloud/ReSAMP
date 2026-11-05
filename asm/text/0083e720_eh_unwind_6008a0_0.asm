.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventHealthLow__dtor:near
extern _CEvent_86CBE8__destructor:near
extern _CEvent_86CC30__destructor:near
extern _CEvent_86CC78__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6008a0:byte
public _eh_unwind_6008a0_0
public _eh_unwind_6008a0_1
public _eh_unwind_6008a0_2
public _eh_unwind_6008a0_3
public _eh_unwind_6008a0_4
public _eh_unwind_6008a0_5
public _eh_unwind_6008a0_6
public _eh_unwind_6008a0_7
public _eh_unwind_6008a0_8
public _eh_handler_6008a0
.text segment byte public use32 'CODE'
_eh_unwind_6008a0_0:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CBE8__destructor
_eh_unwind_6008a0_1:
lea ecx, [ebp - 034h]
jmp near ptr CEventHealthLow__dtor
_eh_unwind_6008a0_2:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CBE8__destructor
_eh_unwind_6008a0_3:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CBE8__destructor
_eh_unwind_6008a0_4:
lea ecx, [ebp - 034h]
jmp near ptr CEventHealthLow__dtor
_eh_unwind_6008a0_5:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CBE8__destructor
_eh_unwind_6008a0_6:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CC78__destructor
_eh_unwind_6008a0_7:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_86CC30__destructor
_eh_unwind_6008a0_8:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_86CC78__destructor
_eh_handler_6008a0:
mov eax, offset _eh_funcinfo_6008a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
