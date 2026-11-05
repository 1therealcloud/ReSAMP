.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HandleKeyDown:near
extern _HandleKeyUp:near
public _Z15KeyboardHandler7RsEventPv
public loc_744892
public loc_7448a0
.text segment byte public use32 'CODE'
_Z15KeyboardHandler7RsEventPv:
mov eax, dword ptr [esp + 4]
sub eax, 01Ch
je short loc_7448a0
dec eax
je short loc_744892
mov eax, 2
ret
loc_744892:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _HandleKeyUp
add esp, 4
ret
loc_7448a0:
mov ecx, dword ptr [esp + 8]
push ecx
call near ptr _HandleKeyDown
add esp, 4
ret
db 090h,090h
.text ends
end
