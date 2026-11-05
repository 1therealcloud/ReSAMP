.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj:near
extern _ZN10CModelInfo12AddTimeModelEi:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTimeInfo18FindOtherTimeModelEPKc:near
extern aDSSD:byte
extern aDSSDFDDD:byte
extern aDSSDFFDDD:byte
extern aDSSDFFFDDD:byte
extern aDSSFDDD:byte
extern sscanf:near
extern unk_858b90:byte
public _ZN11CFileLoader14LoadTimeObjectEPKc
public loc_5b3e33
public loc_5b3e62
public loc_5b3eb9
public loc_5b3ef6
public loc_5b3f2c
public loc_5b3f9d
.text segment byte public use32 'CODE'
_ZN11CFileLoader14LoadTimeObjectEPKc:
sub esp, 050h
push esi
mov esi, dword ptr [esp + 058h]
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 01Ch]
push eax
push offset aDSSFDDD
push esi
call near ptr sscanf
add esp, 024h
cmp eax, 7
jne short loc_5b3e33
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp near ptr loc_5b3f2c
loc_5b3e33:
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 010h]
push ecx
push offset aDSSD
push esi
call near ptr sscanf
add esp, 018h
cmp eax, 4
je short loc_5b3e62
or eax, 0FFFFFFFFh
pop esi
add esp, 050h
ret
loc_5b3e62:
mov eax, dword ptr [esp + 0Ch]
dec eax
je near ptr loc_5b3ef6
dec eax
je short loc_5b3eb9
dec eax
jne near ptr loc_5b3f2c
lea edx, [esp + 010h]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 024h]
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 028h]
push edx
push offset aDSSDFFFDDD
push esi
call near ptr sscanf
add esp, 030h
jmp short loc_5b3f2c
loc_5b3eb9:
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 024h]
push edx
push offset aDSSDFFDDD
push esi
call near ptr sscanf
add esp, 02Ch
jmp short loc_5b3f2c
loc_5b3ef6:
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 050h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 020h]
push ecx
push offset aDSSDFDDD
push esi
call near ptr sscanf
add esp, 028h
loc_5b3f2c:
mov edx, dword ptr [esp + 4]
push edi
push edx
call near ptr _ZN10CModelInfo12AddTimeModelEi
mov esi, eax
mov eax, dword ptr [esi]
add esp, 4
mov ecx, esi
call dword ptr [eax + 014h]
mov ecx, dword ptr [esp + 0Ch]
lea edx, [esp + 028h]
push edx
mov edi, eax
mov dword ptr [esi + 018h], ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esi + 4], eax
add esp, 4
lea eax, [esp + 040h]
push eax
mov ecx, esi
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov al, byte ptr [esp + 014h]
mov cl, byte ptr [esp + 018h]
mov byte ptr [edi], cl
mov byte ptr [edi + 1], al
mov edx, dword ptr [esp + 01Ch]
push edx
push esi
call near ptr _Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj
add esp, 8
lea eax, [esp + 028h]
push eax
mov ecx, edi
call near ptr _ZN9CTimeInfo18FindOtherTimeModelEPKc
test eax, eax
pop edi
je short loc_5b3f9d
mov cx, word ptr [esp + 4]
mov word ptr [eax + 2], cx
loc_5b3f9d:
mov eax, dword ptr [esp + 4]
pop esi
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
