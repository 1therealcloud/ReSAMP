.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequence5FlushEv:near
public _sub_636BC0
public loc_636bd5
.text segment byte public use32 'CODE'
_sub_636BC0:
dec dword ptr [ecx + 03Ch]
jne short loc_636bd5
mov al, byte ptr [ecx + 038h]
test al, al
je short loc_636bd5
mov byte ptr [ecx + 038h], 0
jmp near ptr _ZN20CTaskComplexSequence5FlushEv
loc_636bd5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
