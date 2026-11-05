.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN13CQuadTreeNode7AddItemEPvRK5CRect:near
extern _ZN9CColAccel14isCacheLoadingEv:near
extern _ZN9CColAccel9getIplDefEi:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
extern _strrchr:near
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
extern aSavehous:byte
extern aStadint:byte
extern a_stream:byte
extern strcasecmp:near
extern strchr:near
extern strncasecmp:near
extern unk_858980:byte
extern unk_8e3efc:byte
public _ZN9CIplStore16SetupRelatedIplsEPKciPP7CEntity
public loc_404e10
public loc_404e18
public loc_404e20
public loc_404e2c
public loc_404f6d
public loc_404f72
public loc_404fb1
public loc_404fd0
public loc_405029
public loc_40502e
public loc_40504a
public loc_405060
public loc_405076
public loc_4050b2
public loc_4050b6
public loc_4050cb
public loc_4050d0
public loc_4050db
public loc_4050e5
.text segment byte public use32 'CODE'
_ZN9CIplStore16SetupRelatedIplsEPKciPP7CEntity:
sub esp, 05Ch
mov eax, dword ptr [esp + 060h]
push ebp
push esi
push 05Ch
push eax
mov byte ptr [esp + 013h], 0
call near ptr _strrchr
mov esi, eax
xor ebp, ebp
add esp, 8
cmp esi, ebp
je short loc_404e10
push 02Eh
push esi
call near ptr strchr
add esp, 8
cmp eax, ebp
jne short loc_404e18
loc_404e10:
pop esi
xor eax, eax
pop ebp
add esp, 05Ch
ret
loc_404e18:
inc esi
xor ecx, ecx
cmp esi, eax
je short loc_404e2c
nop
loc_404e20:
mov dl, byte ptr [esi]
mov byte ptr [esp + ecx*1 + 010h], dl
inc ecx
inc esi
cmp esi, eax
jne short loc_404e20
loc_404e2c:
lea eax, [esp + 010h]
lea esi, [esp + ecx*1 + 010h]
push offset aGen_int1
push eax
mov byte ptr [esi], 0
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea ecx, [esp + 010h]
push offset aGen_int2
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea edx, [esp + 010h]
push offset aGen_int3
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea eax, [esp + 010h]
push offset aGen_int4
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea ecx, [esp + 010h]
push offset aGen_int5
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea edx, [esp + 010h]
push offset aGen_intb
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea eax, [esp + 010h]
push offset aSavehous
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
je near ptr loc_404f6d
lea ecx, [esp + 010h]
push offset aStadint
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404f6d
lea edx, [esp + 010h]
push offset aInt_la
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404f6d
lea eax, [esp + 010h]
push offset aInt_sf
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404f6d
lea ecx, [esp + 010h]
push offset aInt_veg
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404f6d
lea edx, [esp + 010h]
push offset aInt_cont
push edx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404f6d
lea eax, [esp + 010h]
push offset aLevelmap
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_404f72
loc_404f6d:
mov byte ptr [esp + 0Bh], 1
loc_404f72:
mov ecx, dword ptr ds:[a_stream]
mov edx, dword ptr ds:[unk_858980]
mov eax, dword ptr [esp + 070h]
push ebx
push edi
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
mov dword ptr ds:[unk_8e3efc], eax
call near ptr _ZN9CColAccel14isCacheLoadingEv
test al, al
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 8]
je near ptr loc_40504a
xor ebx, ebx
cmp ecx, ebp
jle near ptr loc_4050e5
mov dword ptr [esp + 014h], ebp
loc_404fb1:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ebx + ecx*1], 0
js short loc_40502e
mov ebp, dword ptr [eax]
add ebp, dword ptr [esp + 014h]
je short loc_40502e
lea eax, [esp + 018h]
lea edx, [eax + 1]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_404fd0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_404fd0
sub eax, edx
push eax
lea edx, [ebp + 010h]
push edx
lea eax, [esp + 020h]
push eax
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_405029
lea ecx, [esp + 038h]
push ebx
push ecx
call near ptr _ZN9CColAccel9getIplDefEi
mov dx, word ptr [esp + 07Ch]
add esp, 8
mov esi, eax
mov al, byte ptr [esp + 013h]
mov ecx, 0Dh
mov edi, ebp
rep movsd
push ebp
mov word ptr [ebp + 02Ah], dx
mov byte ptr [ebp + 02Ch], al
mov byte ptr [ebp + 02Dh], 0
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
push ebp
call near ptr _ZN13CQuadTreeNode7AddItemEPvRK5CRect
loc_405029:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_40502e:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 8]
inc ebx
add edx, 034h
cmp ebx, ecx
mov dword ptr [esp + 014h], edx
jl near ptr loc_404fb1
jmp near ptr loc_4050e5
loc_40504a:
xor edi, edi
cmp ecx, ebp
jle near ptr loc_4050db
mov ebx, dword ptr [esp + 074h]
jmp short loc_405060
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_405060:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_4050d0
mov esi, dword ptr [eax]
add esi, ebp
je short loc_4050d0
lea eax, [esp + 018h]
lea edx, [eax + 1]
loc_405076:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_405076
sub eax, edx
push eax
lea edx, [esi + 010h]
push edx
lea eax, [esp + 020h]
push eax
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_4050cb
mov cl, byte ptr [esp + 013h]
mov word ptr [esi + 02Ah], bx
mov byte ptr [esi + 02Ch], cl
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [eax + 4]
cmp byte ptr [edi + edx*1], 0
jns short loc_4050b2
xor eax, eax
jmp short loc_4050b6
loc_4050b2:
mov eax, dword ptr [eax]
add eax, ebp
loc_4050b6:
mov byte ptr [eax + 02Fh], 0
lea eax, [edi + 062A7h]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_4050cb:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_4050d0:
mov ecx, dword ptr [eax + 8]
inc edi
add ebp, 034h
cmp edi, ecx
jl short loc_405060
loc_4050db:
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
loc_4050e5:
mov eax, dword ptr ds:[unk_8e3efc]
mov edx, dword ptr [esp + 078h]
pop edi
pop ebx
sub eax, edx
pop esi
sar eax, 2
mov dword ptr ds:[unk_8e3efc], 0
pop ebp
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
