.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequence5FlushEv:near
public _sub_463610
public loc_46362b
.text segment byte public use32 'CODE'
_sub_463610:
mov eax, dword ptr [ecx + 03Ch]
test eax, eax
mov al, byte ptr [esp + 4]
jne short loc_46362b
cmp al, 1
jne short loc_46362b
mov byte ptr [ecx + 038h], 0
call near ptr _ZN20CTaskComplexSequence5FlushEv
ret 4
loc_46362b:
mov byte ptr [ecx + 038h], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
