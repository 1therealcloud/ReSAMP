.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public sub_617e00
public loc_617e16
.text segment byte public use32 'CODE'
sub_617e00:
lea eax, [ecx + 030h]
mov ecx, dword ptr [esp + 4]
test ecx, ecx
mov dword ptr [eax], ecx
je short loc_617e16
mov dword ptr [esp + 4], eax
jmp near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_617e16:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
