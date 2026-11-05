.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CAudioFileWindowsMedia__seek
public loc_502b74
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__seek:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_502b74
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 020030h]
imul edx, edx, 02710h
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push edx
push eax
call dword ptr [ecx + 014h]
loc_502b74:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
