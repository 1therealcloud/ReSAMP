.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_BreakablePlugin:byte
public _Z20BreakableConstructorPvii
public loc_59cd85
.text segment byte public use32 'CODE'
_Z20BreakableConstructorPvii:
mov ecx, dword ptr ds:[g_BreakablePlugin]
test ecx, ecx
mov eax, dword ptr [esp + 4]
jle short loc_59cd85
mov dword ptr [ecx + eax*1], 0
loc_59cd85:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
