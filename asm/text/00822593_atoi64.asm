.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___isctype_mt:near
extern ___updatetlocinfo:near
extern __allmul:near
extern __getptd:near
extern unk_8e2f14:byte
public __atoi64
public loc_8225ae
public loc_8225b2
public loc_8225c9
public loc_8225d3
public loc_8225da
public loc_8225ea
public loc_8225ee
public loc_8225f2
public loc_822601
public loc_822604
public loc_822629
public loc_822639
.text segment byte public use32 'CODE'
__atoi64:
push ebx
push ebp
push esi
push edi
call near ptr __getptd
mov edi, dword ptr [eax + 064h]
cmp edi, dword ptr ds:[unk_8e2f14]
je short loc_8225ae
call near ptr ___updatetlocinfo
mov edi, eax
loc_8225ae:
mov esi, dword ptr [esp + 014h]
loc_8225b2:
cmp dword ptr [edi + 028h], 1
movzx eax, byte ptr [esi]
jle short loc_8225c9
push 8
push eax
push edi
call near ptr ___isctype_mt
add esp, 0Ch
jmp short loc_8225d3
loc_8225c9:
mov ecx, dword ptr [edi + 048h]
movzx eax, byte ptr [ecx + eax*2]
and eax, 8
loc_8225d3:
test eax, eax
je short loc_8225da
inc esi
jmp short loc_8225b2
loc_8225da:
movzx edi, byte ptr [esi]
inc esi
cmp edi, 02Dh
mov ebx, edi
je short loc_8225ea
cmp edi, 02Bh
jne short loc_8225ee
loc_8225ea:
movzx edi, byte ptr [esi]
inc esi
loc_8225ee:
xor eax, eax
xor edx, edx
loc_8225f2:
cmp edi, 030h
jl short loc_822601
cmp edi, 039h
jg short loc_822601
sub edi, 030h
jmp short loc_822604
loc_822601:
or edi, 0FFFFFFFFh
loc_822604:
cmp edi, -1
je short loc_822629
push 0
push 0Ah
push edx
push eax
call near ptr __allmul
mov ecx, eax
mov ebp, edx
mov eax, edi
movzx edi, byte ptr [esi]
cdq
add ecx, eax
adc ebp, edx
mov eax, ecx
mov edx, ebp
inc esi
jmp short loc_8225f2
loc_822629:
pop edi
pop esi
pop ebp
cmp ebx, 02Dh
pop ebx
jne short loc_822639
neg eax
adc edx, 0
neg edx
loc_822639:
ret
.text ends
end
