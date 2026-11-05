.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CCollisionFile__allocate:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern aGen_int1:byte
extern aGen_int2:byte
extern aGen_int3:byte
extern aGen_int4:byte
extern aGen_int5:byte
extern aGen_intb:byte
extern aInt_cont:byte
extern aInt_la:byte
extern aInt_sf:byte
extern aInt_veg:byte
extern aLevelmap:byte
extern aProc_int:byte
extern aProc_int2:byte
extern aProcobj:byte
extern aProps:byte
extern aProps2:byte
extern aSavehous:byte
extern aStadint:byte
extern strcasecmp:near
extern strncasecmp:near
public _ZN9CColStore10AddColSlotEPKc
public loc_4111bf
public loc_4111c3
public loc_41130f
public loc_411313
.text segment byte public use32 'CODE'
_ZN9CColStore10AddColSlotEPKc:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
push esi
push edi
call near ptr _CPool_CCollisionFile__allocate
mov edi, dword ptr [esp + 0Ch]
mov esi, eax
xor eax, eax
mov ecx, 0C9742400h
push offset aProcobj
push edi
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 029h], al
mov byte ptr [esi + 02Ah], al
mov byte ptr [esi + 02Bh], al
mov dword ptr [esi], 049742400h
mov dword ptr [esi + 0Ch], 049742400h
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 4], ecx
mov word ptr [esi + 022h], 07FFFh
mov word ptr [esi + 024h], 08000h
mov word ptr [esi + 026h], ax
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4111bf
push offset aProc_int
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4111bf
push offset aProc_int2
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4111c3
loc_4111bf:
mov byte ptr [esi + 02Ah], 1
loc_4111c3:
push 6
push offset aInt_la
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 6
push offset aInt_sf
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 7
push offset aInt_veg
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aInt_cont
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_int1
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_int2
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_int3
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_int4
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_int5
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je near ptr loc_41130f
push 8
push offset aGen_intb
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je short loc_41130f
push 8
push offset aSavehous
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je short loc_41130f
push offset aProps
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_41130f
push offset aProps2
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_41130f
push 8
push offset aLevelmap
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je short loc_41130f
push 7
push offset aStadint
push edi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_411313
loc_41130f:
mov byte ptr [esi + 02Bh], 1
loc_411313:
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
sub esi, dword ptr [eax]
mov eax, 02E8BA2E9h
imul esi
mov eax, edx
sar eax, 3
mov ecx, eax
shr ecx, 01Fh
pop edi
add eax, ecx
pop esi
ret
.text ends
end
