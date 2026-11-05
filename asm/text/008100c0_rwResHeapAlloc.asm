.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_810140:near
public __rwResHeapAlloc
public loc_8100d9
public loc_8100ee
public loc_8100f9
public loc_8100fe
public loc_810112
public loc_810117
public loc_81012a
.text segment byte public use32 'CODE'
__rwResHeapAlloc:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea ecx, [eax + 01Fh]
xor esi, esi
mov eax, dword ptr [edi + 4]
and ecx, 0FFFFFFE0h
test eax, eax
je short loc_8100f9
loc_8100d9:
test esi, esi
jne short loc_8100fe
mov edx, dword ptr [eax + 010h]
not edx
test dl, 1
je short loc_8100ee
cmp dword ptr [eax + 0Ch], ecx
jb short loc_8100ee
mov esi, eax
loc_8100ee:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_8100d9
test esi, esi
jne short loc_8100fe
loc_8100f9:
pop edi
xor eax, eax
pop esi
ret
loc_8100fe:
mov edx, dword ptr [esi + 0Ch]
lea eax, [ecx + 040h]
cmp edx, eax
jbe short loc_810112
push ecx
push esi
call near ptr sub_810140
add esp, 8
loc_810112:
cmp esi, dword ptr [edi + 4]
jne short loc_81012a
loc_810117:
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr [ecx + 4]
test eax, eax
mov dword ptr [edi + 4], eax
je short loc_81012a
test byte ptr [eax + 010h], 1
jne short loc_810117
loc_81012a:
mov dword ptr [esi + 010h], 1
lea eax, [esi + 020h]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
