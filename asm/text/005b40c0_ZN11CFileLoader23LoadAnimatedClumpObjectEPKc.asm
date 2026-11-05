.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj:near
extern _ZN10CModelInfo13AddClumpModelEi:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aDSSSFD:byte
extern aNull:byte
extern sscanf:near
extern unk_85bbe0:byte
public _ZN11CFileLoader23LoadAnimatedClumpObjectEPKc
public loc_5b4135
public loc_5b418c
public loc_5b4190
public loc_5b41ac
.text segment byte public use32 'CODE'
_ZN11CFileLoader23LoadAnimatedClumpObjectEPKc:
sub esp, 04Ch
mov eax, dword ptr ds:[aNull]
mov cl, byte ptr ds:[unk_85bbe0]
xor edx, edx
mov dword ptr [esp + 011h], edx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 015h], edx
mov word ptr [esp + 019h], dx
mov byte ptr [esp + 010h], cl
lea eax, [esp + 8]
push eax
mov byte ptr [esp + 01Fh], dl
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 014h]
push edx
lea eax, [esp + 040h]
push eax
mov eax, dword ptr [esp + 060h]
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 014h]
push edx
push offset aDSSSFD
push eax
mov dword ptr [esp + 020h], 0FFFFFFFFh
mov dword ptr [esp + 024h], 044FA0000h
call near ptr sscanf
add esp, 020h
cmp eax, 6
je short loc_5b4135
or eax, 0FFFFFFFFh
add esp, 04Ch
ret
loc_5b4135:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push ebx
push ecx
call near ptr _ZN10CModelInfo13AddClumpModelEi
lea edx, [esp + 024h]
push edx
mov ebx, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [ebx + 4], eax
add esp, 8
lea eax, [esp + 038h]
push eax
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ebx]
lea eax, [esp + 010h]
mov dword ptr [ebx + 018h], ecx
push eax
mov ecx, ebx
call dword ptr [edx + 030h]
mov eax, dword ptr [esp + 0Ch]
push eax
push ebx
mov edx, eax
call near ptr _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj
add esp, 8
test dl, 020h
je short loc_5b418c
or byte ptr [ebx + 013h], 4
jmp short loc_5b4190
loc_5b418c:
and byte ptr [ebx + 013h], 0FBh
loc_5b4190:
push esi
push edi
mov edi, offset aNull
lea esi, [esp + 018h]
mov ecx, 5
xor edx, edx
repe cmpsb
pop edi
pop esi
je short loc_5b41ac
or byte ptr [ebx + 013h], 1
loc_5b41ac:
mov eax, dword ptr [esp + 4]
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
