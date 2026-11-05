.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager16ms_numAnimationsE:byte
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN19CAnimBlendHierarchy8ShutdownEv:near
extern _ZN20CAnimBlendAssocGroupD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
extern unk_b5eb50:byte
public _ZN12CAnimManager8ShutdownEv
public loc_4d4133
public loc_4d4160
public loc_4d4175
public loc_4d41b4
.text segment byte public use32 'CODE'
_ZN12CAnimManager8ShutdownEv:
push esi
xor esi, esi
loc_4d4133:
lea eax, [esi + 063E7h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
inc esi
cmp esi, 0B4h
jl short loc_4d4133
mov eax, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
xor esi, esi
test eax, eax
jle short loc_4d4175
push edi
mov edi, offset _ZN12CAnimManager14ms_aAnimationsE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4d4160:
mov ecx, edi
call near ptr _ZN19CAnimBlendHierarchy8ShutdownEv
mov eax, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
inc esi
add edi, 018h
cmp esi, eax
jl short loc_4d4160
pop edi
loc_4d4175:
mov ecx, dword ptr ds:[unk_b5eb50]
push ecx
call near ptr _ZdlPv
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
add esp, 4
test eax, eax
mov dword ptr ds:[unk_b5eb50], 0
je short loc_4d41b4
mov edx, dword ptr [eax - 4]
lea esi, [eax - 4]
push offset _ZN20CAnimBlendAssocGroupD2Ev
push edx
push 014h
push eax
call near ptr __vector_destructor
push esi
call near ptr _ZdlPv
add esp, 4
loc_4d41b4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
