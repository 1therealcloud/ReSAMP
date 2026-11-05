.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CKeyboardState5ClearEv:near
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad11OldKeyStateE:byte
extern _ZN4CPad12TempKeyStateE:byte
public _ZN4CPad20ClearKeyBoardHistoryEv
.text segment byte public use32 'CODE'
_ZN4CPad20ClearKeyBoardHistoryEv:
mov ecx, offset _ZN4CPad11NewKeyStateE
call near ptr _ZN14CKeyboardState5ClearEv
mov ecx, offset _ZN4CPad11OldKeyStateE
call near ptr _ZN14CKeyboardState5ClearEv
mov ecx, offset _ZN4CPad12TempKeyStateE
jmp near ptr _ZN14CKeyboardState5ClearEv
db 090h,090h
.text ends
end
