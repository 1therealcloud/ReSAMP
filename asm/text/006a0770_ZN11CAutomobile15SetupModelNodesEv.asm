.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
public _ZN11CAutomobile15SetupModelNodesEv
.text segment byte public use32 'CODE'
_ZN11CAutomobile15SetupModelNodesEv:
mov edx, ecx
push esi
push edi
lea esi, [edx + 0648h]
xor eax, eax
mov ecx, 019h
mov edi, esi
rep stosd
mov eax, dword ptr [edx + 018h]
push esi
push eax
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
add esp, 8
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
