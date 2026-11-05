.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline11ObjPipelineE:byte
public _sub_5D5FC0
.text segment byte public use32 'CODE'
_sub_5D5FC0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE]
push esi
mov esi, dword ptr [ecx + 06Ch]
xor eax, eax
cmp edx, esi
sete al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
