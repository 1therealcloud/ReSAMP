.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN7CObject15SetRelatedDummyEP12CDummyObject
.text segment byte public use32 'CODE'
_ZN7CObject15SetRelatedDummyEP12CDummyObject:
lea eax, [ecx + 0170h]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov dword ptr [esp + 4], eax
jmp near ptr _ZN7CEntity17RegisterReferenceEPPS_
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
