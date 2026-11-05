.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
public _ZN5CBike15SetupModelNodesEv
.text segment byte public use32 'CODE'
_ZN5CBike15SetupModelNodesEv:
mov edx, ecx
push esi
push edi
lea esi, [edx + 05A0h]
xor eax, eax
mov ecx, 0Ah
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
