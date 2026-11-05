.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern unk_8e4bb0:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
public _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
public loc_40bdaf
public loc_40bdef
public loc_40be0a
public loc_40be43
public loc_40be48
.text segment byte public use32 'CODE'
_ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, offset unk_8e4c00
sub edi, esi
lea ecx, [ecx]
loc_40bdaf:
mov eax, dword ptr [esi + edi*1]
test eax, eax
jl short loc_40be0a
mov eax, dword ptr [esi]
test eax, eax
jl short loc_40bdef
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
push edx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8e4bb0]
add esp, 8
dec eax
mov dword ptr [esi], 0FFFFFFFFh
mov dword ptr ds:[unk_8e4bb0], eax
loc_40bdef:
mov eax, dword ptr [esi + edi*1]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov ecx, dword ptr [esi + edi*1]
mov eax, dword ptr ds:[unk_8e4bb0]
add esp, 8
mov dword ptr [esi], ecx
inc eax
jmp short loc_40be43
loc_40be0a:
cmp eax, -2
jne short loc_40be48
mov eax, dword ptr [esi]
test eax, eax
jl short loc_40be48
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov edx, dword ptr [esi]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8e4bb0]
add esp, 8
mov dword ptr [esi], 0FFFFFFFFh
dec eax
loc_40be43:
mov dword ptr ds:[unk_8e4bb0], eax
loc_40be48:
add esi, 4
cmp esi, offset unk_8e4c20
jl near ptr loc_40bdaf
pop edi
pop esi
ret
db 0A7h,090h,090h,090h,090h,090h
.text ends
end
