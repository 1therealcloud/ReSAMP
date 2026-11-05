.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CabDriverModelRandomizedIndex:byte
extern _ZN9CTheZones11m_CurrLevelE:byte
extern __ftol2:near
extern _rand:near
extern _taxiDriverModelsByTown:byte
extern unk_858b14:byte
extern unk_858b18:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming24GetDefaultCabDriverModelEv
public loc_407daa
public loc_407db2
.text segment byte public use32 'CODE'
_ZN10CStreaming24GetDefaultCabDriverModelEv:
push ecx
mov ecx, dword ptr ds:[CabDriverModelRandomizedIndex]
mov eax, dword ptr [ecx*4 + _taxiDriverModelsByTown]
push ebx
lea edx, [eax + eax*4]
mov bl, byte ptr [edx*4 + unk_8e4cd0]
test bl, bl
pop ebx
jne short loc_407db2
push esi
mov esi, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
test esi, esi
je short loc_407daa
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
lea ecx, [esi + esi*1]
sub ecx, eax
sub ecx, 2
mov dword ptr ds:[CabDriverModelRandomizedIndex], ecx
loc_407daa:
mov eax, dword ptr [ecx*4 + _taxiDriverModelsByTown]
pop esi
loc_407db2:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
