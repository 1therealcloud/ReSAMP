.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar13airstrip_blipE:byte
extern _ZN6CRadar17airstrip_locationE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern aRadar02d:byte
extern gRadarTextures:byte
extern sprintf:near
extern unk_ba870c:byte
extern unk_baa264:byte
public _ZN6CRadar10InitialiseEv
public loc_587fd1
public loc_587ff2
public loc_588010
.text segment byte public use32 'CODE'
_ZN6CRadar10InitialiseEv:
sub esp, 010h
xor edx, edx
push esi
mov dword ptr ds:[_ZN6CRadar13airstrip_blipE], edx
mov byte ptr ds:[_ZN6CRadar17airstrip_locationE], dl
mov eax, offset unk_ba870c
mov esi, 03F800000h
mov ecx, 1
loc_587fd1:
cmp eax, offset unk_ba870c
jl short loc_587ff2
cmp eax, offset unk_baa264
jge short loc_587ff2
and byte ptr [eax + 0Ah], 0C0h
mov dword ptr [eax - 4], esi
mov word ptr [eax], cx
mov dword ptr [eax + 4], edx
mov byte ptr [eax + 8], dl
mov byte ptr [eax + 9], cl
loc_587ff2:
mov word ptr [eax - 8], cx
add eax, 028h
cmp eax, offset unk_baa264
jl short loc_587fd1
mov dword ptr ds:[_ZN6CRadar12m_radarRangeE], 043AF0000h
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_588010:
push esi
lea eax, [esp + 8]
push offset aRadar02d
push eax
call near ptr sprintf
lea ecx, [esp + 010h]
push ecx
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 010h
mov dword ptr [esi*4 + gRadarTextures], eax
inc esi
cmp esi, 090h
jl short loc_588010
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
