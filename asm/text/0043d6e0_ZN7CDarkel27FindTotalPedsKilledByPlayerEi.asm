.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969a70:byte
public _ZN7CDarkel27FindTotalPedsKilledByPlayerEi
public loc_43d6f4
.text segment byte public use32 'CODE'
_ZN7CDarkel27FindTotalPedsKilledByPlayerEi:
mov ecx, dword ptr [esp + 4]
push esi
xor eax, eax
lea ecx, [ecx*2 + unk_969a70]
mov edx, 028h
push edi
loc_43d6f4:
movsx edi, word ptr [ecx - 01Ch]
movsx esi, word ptr [ecx - 020h]
add esi, edi
movsx edi, word ptr [ecx - 018h]
add esi, edi
movsx edi, word ptr [ecx - 014h]
add esi, edi
movsx edi, word ptr [ecx - 010h]
add esi, edi
movsx edi, word ptr [ecx - 0Ch]
add esi, edi
movsx edi, word ptr [ecx - 8]
add esi, edi
movsx edi, word ptr [ecx - 4]
add esi, edi
movsx edi, word ptr [ecx + 4]
add esi, edi
movsx edi, word ptr [ecx]
add edi, eax
add ecx, 028h
dec edx
lea eax, [esi + edi*1]
jne short loc_43d6f4
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
