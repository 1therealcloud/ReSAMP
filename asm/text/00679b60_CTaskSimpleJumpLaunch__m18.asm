.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleJumpLaunch__m18
public loc_679b75
.text segment byte public use32 'CODE'
CTaskSimpleJumpLaunch__m18:
mov eax, dword ptr [ecx + 028h]
test eax, eax
je short loc_679b75
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [ecx + 028h]
mov dword ptr [eax + 01Ch], 0C0800000h
loc_679b75:
cmp dword ptr [esp + 8], 2
sete al
ret 0Ch
.text ends
end
