.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle15DoHeadLightBeamEiR7CMatrixh:near
extern _ZN8CVehicle6RenderEv:near
public _ZN5CBike6RenderEv
public loc_6bde85
.text segment byte public use32 'CODE'
_ZN5CBike6RenderEv:
push ecx
push esi
lea eax, [esp + 4]
push eax
mov esi, ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push 01Eh
mov dword ptr [esp + 0Ch], 0
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 01Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0BB8h
add esp, 010h
mov ecx, esi
mov dword ptr [esi + 04D0h], eax
call near ptr _ZN8CVehicle6RenderEv
test byte ptr [esi + 0584h], 1
je short loc_6bde85
mov ecx, esi
call near ptr _ZN5CBike19CalculateLeanMatrixEv
push 1
lea ecx, [esi + 05CCh]
push ecx
push 0
mov ecx, esi
call near ptr _ZN8CVehicle15DoHeadLightBeamEiR7CMatrixh
loc_6bde85:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 01Eh
call dword ptr [eax + 020h]
add esp, 8
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
