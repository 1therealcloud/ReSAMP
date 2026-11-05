.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CKeyArray12BinarySearchEjP9CKeyEntryss
public loc_69f590
public loc_69f5af
public loc_69f5b2
public loc_69f5b7
public loc_69f5c0
.text segment byte public use32 'CODE'
_ZN9CKeyArray12BinarySearchEjP9CKeyEntryss:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 020h]
cmp si, di
jg short loc_69f5b7
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 014h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69f590:
movsx ecx, di
movsx eax, si
add eax, ecx
cdq
sub eax, edx
sar eax, 1
movzx edx, ax
mov ecx, dword ptr [ebp + edx*8 + 4]
cmp ebx, ecx
je short loc_69f5c0
ja short loc_69f5af
lea edi, [eax - 1]
jmp short loc_69f5b2
loc_69f5af:
lea esi, [eax + 1]
loc_69f5b2:
cmp si, di
jle short loc_69f590
loc_69f5b7:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 010h
loc_69f5c0:
pop edi
movzx eax, ax
pop esi
lea eax, [ebp + eax*8]
pop ebp
pop ebx
ret 010h
db 090h,090h
.text ends
end
