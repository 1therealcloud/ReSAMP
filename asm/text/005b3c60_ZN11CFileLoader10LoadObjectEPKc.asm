.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj:near
extern _ZN10CModelInfo14AddAtomicModelEi:near
extern _ZN10CModelInfo20AddDamageAtomicModelEi:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aDSSD:byte
extern aDSSDFD:byte
extern aDSSDFFD:byte
extern aDSSDFFFD:byte
extern aDSSFD:byte
extern sscanf:near
extern unk_858b90:byte
public _ZN11CFileLoader10LoadObjectEPKc
public loc_5b3ca9
public loc_5b3cd8
public loc_5b3d21
public loc_5b3d54
public loc_5b3d80
public loc_5b3d95
public loc_5b3d9f
.text segment byte public use32 'CODE'
_ZN11CFileLoader10LoadObjectEPKc:
sub esp, 048h
push esi
mov esi, dword ptr [esp + 050h]
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 014h]
push ecx
push offset aDSSFD
push esi
call near ptr sscanf
add esp, 01Ch
cmp eax, 5
jne short loc_5b3ca9
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp near ptr loc_5b3d80
loc_5b3ca9:
lea edx, [esp + 010h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 010h]
push edx
push offset aDSSD
push esi
call near ptr sscanf
add esp, 018h
cmp eax, 4
je short loc_5b3cd8
or eax, 0FFFFFFFFh
pop esi
add esp, 048h
ret
loc_5b3cd8:
mov eax, dword ptr [esp + 010h]
dec eax
je short loc_5b3d54
dec eax
je short loc_5b3d21
dec eax
jne near ptr loc_5b3d80
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 048h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 020h]
push ecx
push offset aDSSDFFFD
push esi
call near ptr sscanf
add esp, 028h
jmp short loc_5b3d80
loc_5b3d21:
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 01Ch]
push edx
push offset aDSSDFFD
push esi
call near ptr sscanf
add esp, 024h
jmp short loc_5b3d80
loc_5b3d54:
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 018h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 018h]
push edx
push offset aDSSDFD
push esi
call near ptr sscanf
add esp, 020h
loc_5b3d80:
mov eax, dword ptr [esp + 0Ch]
test ah, 010h
je short loc_5b3d95
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN10CModelInfo20AddDamageAtomicModelEi
jmp short loc_5b3d9f
loc_5b3d95:
mov ecx, dword ptr [esp + 4]
push ecx
call near ptr _ZN10CModelInfo14AddAtomicModelEi
loc_5b3d9f:
mov edx, dword ptr [esp + 0Ch]
mov esi, eax
lea eax, [esp + 020h]
add esp, 4
push eax
mov dword ptr [esi + 018h], edx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
lea ecx, [esp + 034h]
push ecx
mov ecx, esi
mov dword ptr [esi + 4], eax
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov edx, dword ptr [esp + 0Ch]
push edx
push esi
call near ptr _Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj
mov eax, dword ptr [esp + 0Ch]
add esp, 8
pop esi
add esp, 048h
ret
db 090h,090h
.text ends
end
