.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN8CVehicle13SetModelIndexEj:near
public _ZN11CAutomobile13SetModelIndexEj
.text segment byte public use32 'CODE'
_ZN11CAutomobile13SetModelIndexEj:
mov eax, dword ptr [esp + 4]
push esi
push edi
push eax
mov esi, ecx
call near ptr _ZN8CVehicle13SetModelIndexEj
lea edx, [esi + 0648h]
xor eax, eax
mov edi, edx
mov ecx, 019h
rep stosd
mov ecx, dword ptr [esi + 018h]
push edx
push ecx
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
add esp, 8
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
