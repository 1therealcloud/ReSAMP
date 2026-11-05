.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CheckTaskGoToPOINT:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern unk_86c940:byte
public _ZN16CPedIntelligence20ProcessStaticCounterEv
public loc_6056b2
public loc_6056db
public loc_6056f9
public loc_6056fc
public loc_605712
public loc_60571a
public loc_605734
public loc_60574c
public loc_60574f
public loc_60579a
public loc_6057ac
public loc_6057af
public loc_6057c4
public loc_6057e2
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence20ProcessStaticCounterEv:
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
xor ebp, ebp
cmp eax, ebp
je near ptr loc_6057c4
push eax
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_6057c4
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
cmp edi, ebp
mov ebx, 4
je short loc_6056b2
push edi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_6056b2
mov edi, dword ptr [edi + 8]
cmp edi, ebx
je short loc_6056db
cmp edi, 6
je short loc_6056db
cmp edi, 7
je short loc_6056db
loc_6056b2:
mov ecx, dword ptr [esi + 0278h]
inc ecx
mov eax, ecx
cmp eax, -1
mov dword ptr [esi + 0278h], ecx
jne near ptr loc_6057e2
pop edi
mov dword ptr [esi + 0278h], ebx
mov dword ptr [esi + 0274h], ebp
pop esi
pop ebp
pop ebx
ret
loc_6056db:
mov edx, dword ptr [esi]
cmp dword ptr [edx + 0DCh], ebp
je short loc_60571a
cmp dword ptr [esi + 0278h], ebx
jbe short loc_605712
mov eax, dword ptr [edx + 014h]
cmp eax, ebp
je short loc_6056f9
add eax, 030h
jmp short loc_6056fc
loc_6056f9:
lea eax, [edx + 4]
loc_6056fc:
mov edi, dword ptr [eax]
lea ecx, [esi + 027Ch]
mov dword ptr [ecx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_605712:
mov dword ptr [esi + 0278h], ebp
jmp short loc_605734
loc_60571a:
mov ecx, dword ptr [esi + 0278h]
inc ecx
mov eax, ecx
cmp eax, -1
mov dword ptr [esi + 0278h], ecx
jne short loc_605734
mov dword ptr [esi + 0278h], ebx
loc_605734:
cmp dword ptr [esi + 0278h], ebx
ja near ptr loc_6057e2
mov eax, dword ptr [edx + 014h]
cmp eax, ebp
je short loc_60574c
add eax, 030h
jmp short loc_60574f
loc_60574c:
lea eax, [edx + 4]
loc_60574f:
fld dword ptr [eax]
lea ecx, [esi + 027Ch]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86c940]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_60579a
mov eax, dword ptr [esi + 0274h]
pop edi
inc eax
mov dword ptr [esi + 0274h], eax
pop esi
pop ebp
pop ebx
ret
loc_60579a:
mov dword ptr [esi + 0274h], ebp
mov eax, dword ptr [edx + 014h]
cmp eax, ebp
je short loc_6057ac
add eax, 030h
jmp short loc_6057af
loc_6057ac:
lea eax, [edx + 4]
loc_6057af:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
pop edi
pop esi
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
pop ebp
mov dword ptr [ecx + 8], eax
pop ebx
ret
loc_6057c4:
mov ecx, dword ptr [esi + 0278h]
inc ecx
mov eax, ecx
cmp eax, -1
mov dword ptr [esi + 0278h], ecx
jne short loc_6057e2
mov dword ptr [esi + 0278h], 4
loc_6057e2:
pop edi
mov dword ptr [esi + 0274h], ebp
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h
.text ends
end
