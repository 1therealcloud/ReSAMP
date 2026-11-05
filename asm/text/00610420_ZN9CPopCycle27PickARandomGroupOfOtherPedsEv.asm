.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
public _ZN9CPopCycle27PickARandomGroupOfOtherPedsEv
public loc_610480
public loc_61048c
.text segment byte public use32 'CODE'
_ZN9CPopCycle27PickARandomGroupOfOtherPedsEv:
push ecx
push ebx
push esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov esi, dword ptr ds:[unk_c0bc70]
mov edx, dword ptr ds:[unk_c0bc74]
lea edx, [esi + edx*2]
mov esi, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
xor ebx, ebx
mov bl, byte ptr [esi + 0Fh]
lea edx, [edx + edx*4]
mov ecx, eax
xor eax, eax
and ebx, 01Fh
lea edx, [ebx + edx*4]
lea edx, [edx + edx*8]
lea esi, [edx*2 + unk_c0bc78]
movzx edx, byte ptr [esi]
cmp edx, ecx
jge short loc_61048c
mov edi, edi
loc_610480:
sub ecx, edx
movzx edx, byte ptr [esi + 1]
inc eax
inc esi
cmp edx, ecx
jl short loc_610480
loc_61048c:
pop esi
pop ebx
pop ecx
ret
.text ends
end
