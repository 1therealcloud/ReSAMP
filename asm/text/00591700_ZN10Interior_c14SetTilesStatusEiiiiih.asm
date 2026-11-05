.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10Interior_c14SetTilesStatusEiiiiih
public loc_591758
public loc_591760
public loc_591772
public loc_591784
public loc_591797
public loc_59179b
public loc_59179e
public loc_5917a3
public loc_5917af
public loc_5917b3
.text segment byte public use32 'CODE'
_ZN10Interior_c14SetTilesStatusEiiiiih:
mov eax, dword ptr [esp + 4]
test eax, eax
jl near ptr loc_5917b3
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
test esi, esi
push edi
jl near ptr loc_5917af
mov edx, dword ptr [ecx + 014h]
movzx edi, byte ptr [edx + 2]
mov ebx, dword ptr [esp + 01Ch]
lea ebp, [eax + ebx*1]
cmp ebp, edi
jg near ptr loc_5917af
movzx edx, byte ptr [edx + 3]
mov ebp, dword ptr [esp + 020h]
lea edi, [esi + ebp*1]
cmp edi, edx
jg short loc_5917af
xor edi, edi
test ebx, ebx
jle short loc_5917af
mov bl, byte ptr [esp + 028h]
imul eax, eax, 01Eh
mov edx, dword ptr [esp + 024h]
add eax, esi
lea esi, [eax + ecx*1 + 068h]
loc_591758:
xor ecx, ecx
test ebp, ebp
jle short loc_5917a3
mov edi, edi
loc_591760:
mov al, byte ptr [esi + ecx*1]
cmp al, 9
jne short loc_591772
cmp edx, 5
jne short loc_591772
mov byte ptr [esi + ecx*1], 0Ah
jmp short loc_59179e
loc_591772:
test bl, bl
je short loc_591784
cmp al, 5
je short loc_59179e
cmp al, 7
je short loc_59179e
cmp al, 8
je short loc_59179e
jmp short loc_59179b
loc_591784:
cmp al, 3
jne short loc_591797
cmp edx, 3
je short loc_5917af
cmp edx, 4
jne short loc_59179e
mov byte ptr [esi + ecx*1], dl
jmp short loc_59179e
loc_591797:
test al, al
jne short loc_59179e
loc_59179b:
mov byte ptr [esi + ecx*1], dl
loc_59179e:
inc ecx
cmp ecx, ebp
jl short loc_591760
loc_5917a3:
mov eax, dword ptr [esp + 01Ch]
inc edi
add esi, 01Eh
cmp edi, eax
jl short loc_591758
loc_5917af:
pop edi
pop esi
pop ebp
pop ebx
loc_5917b3:
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
