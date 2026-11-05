.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup12CountMembersEv:near
extern _ZN15CLoadedCarGroup9GetMemberEi:near
extern sub_611e10:near
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
extern unk_9654bc:byte
public _ZN10CStreaming19RemoveLoadedVehicleEv
public loc_40c040
public loc_40c074
public loc_40c083
public loc_40c093
public loc_40c0b1
public loc_40c0e5
public loc_40c0f4
public loc_40c120
public loc_40c14f
public loc_40c15d
public loc_40c165
.text segment byte public use32 'CODE'
_ZN10CStreaming19RemoveLoadedVehicleEv:
sub esp, 030h
push ebx
push esi
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
xor esi, esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
test eax, eax
mov bl, 6
jle short loc_40c083
jmp short loc_40c040
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_40c040:
push esi
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup9GetMemberEi
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [ecx + 8], 0
jne short loc_40c074
lea ecx, [eax + eax*4]
shl ecx, 2
test byte ptr [ecx + unk_8e4cc6], bl
jne short loc_40c074
cmp byte ptr [ecx + unk_8e4cd0], 1
je near ptr loc_40c165
loc_40c074:
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
inc esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp esi, eax
jl short loc_40c040
loc_40c083:
mov al, byte ptr ds:[unk_9654bc]
xor esi, esi
test al, al
je short loc_40c093
mov esi, 2
loc_40c093:
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, esi
jle short loc_40c0f4
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
xor esi, esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
test eax, eax
jle short loc_40c0f4
loc_40c0b1:
push esi
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr _ZN15CLoadedCarGroup9GetMemberEi
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [edx + 8], 0
jne short loc_40c0e5
lea ecx, [eax + eax*4]
shl ecx, 2
test byte ptr [ecx + unk_8e4cc6], bl
jne short loc_40c0e5
cmp byte ptr [ecx + unk_8e4cd0], 1
je near ptr loc_40c165
loc_40c0e5:
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
inc esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp esi, eax
jl short loc_40c0b1
loc_40c0f4:
push edi
mov ecx, 0Bh
mov esi, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
lea edi, [esp + 0Ch]
rep movsd
lea ecx, [esp + 0Ch]
movsw
call near ptr sub_611e10
lea ecx, [esp + 0Ch]
xor esi, esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
test eax, eax
pop edi
jle short loc_40c15d
loc_40c120:
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN15CLoadedCarGroup9GetMemberEi
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [ecx + 8], 0
jne short loc_40c14f
lea ecx, [eax + eax*4]
shl ecx, 2
test byte ptr [ecx + unk_8e4cc6], bl
jne short loc_40c14f
cmp byte ptr [ecx + unk_8e4cd0], 1
je short loc_40c165
loc_40c14f:
lea ecx, [esp + 8]
inc esi
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp esi, eax
jl short loc_40c120
loc_40c15d:
pop esi
xor al, al
pop ebx
add esp, 030h
ret
loc_40c165:
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
pop esi
mov al, 1
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
