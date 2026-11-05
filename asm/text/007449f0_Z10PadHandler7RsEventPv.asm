.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HandlePadButtonDown:near
extern _HandlePadButtonUp:near
public _Z10PadHandler7RsEventPv
public loc_744a02
public loc_744a0b
.text segment byte public use32 'CODE'
_Z10PadHandler7RsEventPv:
mov eax, dword ptr [esp + 4]
sub eax, 01Fh
je short loc_744a0b
dec eax
je short loc_744a02
mov eax, 2
ret
loc_744a02:
mov eax, dword ptr [esp + 8]
jmp near ptr _HandlePadButtonUp
loc_744a0b:
mov eax, dword ptr [esp + 8]
jmp near ptr _HandlePadButtonDown
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
