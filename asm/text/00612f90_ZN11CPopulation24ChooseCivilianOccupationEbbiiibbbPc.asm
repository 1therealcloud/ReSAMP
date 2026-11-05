.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation25NumberOfPedsInUseInteriorE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN8CWeather4RainE:byte
extern canPedModelRunScript:near
extern sub_610720:near
extern sub_610f50:near
extern sub_611760:near
extern unk_858b1c:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
extern unk_8e4cd0:byte
public _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
public loc_612fb5
public loc_612fc5
public loc_612fe5
public loc_612ff0
public loc_613044
public loc_61305d
public loc_613076
public loc_61308f
public loc_6130a3
public loc_6130bf
public loc_6130d1
public loc_6130ee
public loc_61310b
public loc_61312b
public loc_61314f
public loc_613164
public loc_61316e
.text segment byte public use32 'CODE'
_ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:
sub esp, 8
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
db 0C7h,044h,024h,00h,03h,00h,00h,00h ; mov dword ptr [esp], 3
je short loc_612fb5
cmp dword ptr ds:[_ZN11CPopulation25NumberOfPedsInUseInteriorE], 014h
jle short loc_612fb5
db 0C7h,044h,024h,00h,05h,00h,00h,00h ; mov dword ptr [esp], 5
loc_612fb5:
mov al, byte ptr [esp + 024h]
test al, al
jne short loc_612fc5
db 0C7h,044h,024h,00h,07h,00h,00h,00h ; mov dword ptr [esp], 7
loc_612fc5:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
test eax, eax
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 014h], 0
jle near ptr loc_61314f
mov ebp, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 024h]
loc_612fe5:
mov edi, offset unk_8e4c00
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_612ff0:
mov esi, dword ptr [edi]
test esi, esi
jl near ptr loc_61312b
lea eax, [esi + esi*4]
cmp byte ptr [eax*4 + unk_8e4cd0], 1
jne near ptr loc_61312b
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 8]
cmp edx, dword ptr [esp + 014h]
jne near ptr loc_61312b
cmp esi, dword ptr [esp + 028h]
je near ptr loc_61312b
push esi
call near ptr sub_610720
add esp, 4
test al, al
jne short loc_613044
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je near ptr loc_61312b
loc_613044:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_61305d
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [eax + 031h], 010h
je near ptr loc_61312b
loc_61305d:
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_613076
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [ecx + 028h], 4
jne near ptr loc_61312b
loc_613076:
mov al, byte ptr [esp + 020h]
test al, al
je short loc_61308f
mov edx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [edx + 028h], 5
jne near ptr loc_61312b
loc_61308f:
test ebx, ebx
jl short loc_6130a3
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp ebx, dword ptr [eax + 024h]
jne near ptr loc_61312b
loc_6130a3:
mov al, byte ptr [esp + 038h]
test al, al
je short loc_6130d1
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 028h]
cmp eax, 011h
jl short loc_6130bf
cmp eax, 016h
jle short loc_61312b
loc_6130bf:
mov edx, dword ptr [esp + 03Ch]
push edx
push esi
call near ptr canPedModelRunScript
add esp, 8
test al, al
je short loc_61312b
loc_6130d1:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_6130ee
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 028h]
cmp eax, 6
jl short loc_6130ee
cmp eax, 016h
jle short loc_61312b
loc_6130ee:
cmp ebp, -1
jle short loc_61310b
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 02Ch]
push ebp
push edx
call near ptr sub_610f50
add esp, 8
test al, al
je short loc_61312b
loc_61310b:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jnp short loc_613164
push esi
call near ptr sub_611760
add esp, 4
test al, al
je short loc_613164
loc_61312b:
add edi, 4
cmp edi, offset unk_8e4c20
jl near ptr loc_612ff0
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_612fe5
loc_61314f:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_61316e
pop edi
pop esi
pop ebp
mov eax, 7
pop ebx
add esp, 8
ret
loc_613164:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_61316e:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
