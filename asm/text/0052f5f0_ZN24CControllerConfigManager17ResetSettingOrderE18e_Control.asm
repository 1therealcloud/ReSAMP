.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
public loc_52f604
public loc_52f613
public loc_52f61e
public loc_52f629
public loc_52f634
public loc_52f64a
public loc_52f66b
public loc_52f66d
public loc_52f672
public loc_52f693
public loc_52f695
public loc_52f69a
public loc_52f6be
public loc_52f6c2
public loc_52f6cc
public loc_52f6dd
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor eax, eax
mov esi, ecx
mov ebp, 1
shl edi, 2
loc_52f604:
mov ebx, dword ptr [esi + edi*8 + 0B74h]
xor dl, dl
cmp ebx, ebp
jne short loc_52f613
mov dl, 1
loc_52f613:
cmp dword ptr [esi + edi*8 + 0B7Ch], ebp
jne short loc_52f61e
mov dl, 1
loc_52f61e:
cmp dword ptr [esi + edi*8 + 0B84h], ebp
jne short loc_52f629
mov dl, 1
loc_52f629:
cmp dword ptr [esi + edi*8 + 0B8Ch], ebp
jne short loc_52f634
mov dl, 1
loc_52f634:
xor cl, cl
test dl, dl
jne near ptr loc_52f6cc
cmp ebx, ebp
jle short loc_52f64a
test ebx, ebx
je short loc_52f64a
mov cl, 1
xor eax, eax
loc_52f64a:
mov edx, dword ptr [esi + edi*8 + 0B7Ch]
cmp edx, ebp
jle short loc_52f672
test edx, edx
je short loc_52f672
test cl, cl
je short loc_52f66b
lea ebx, [edi + eax*1]
cmp edx, dword ptr [esi + ebx*8 + 0B74h]
jge short loc_52f672
jmp short loc_52f66d
loc_52f66b:
mov cl, 1
loc_52f66d:
mov eax, 1
loc_52f672:
mov edx, dword ptr [esi + edi*8 + 0B84h]
cmp edx, ebp
jle short loc_52f69a
test edx, edx
je short loc_52f69a
test cl, cl
je short loc_52f693
lea ebx, [edi + eax*1]
cmp edx, dword ptr [esi + ebx*8 + 0B74h]
jge short loc_52f69a
jmp short loc_52f695
loc_52f693:
mov cl, 1
loc_52f695:
mov eax, 2
loc_52f69a:
mov edx, dword ptr [esi + edi*8 + 0B8Ch]
cmp edx, ebp
jle short loc_52f6be
test edx, edx
je short loc_52f6be
test cl, cl
je short loc_52f6dd
lea ebx, [edi + eax*1]
cmp edx, dword ptr [esi + ebx*8 + 0B74h]
jge short loc_52f6be
mov eax, 3
loc_52f6be:
test cl, cl
je short loc_52f6cc
loc_52f6c2:
lea ecx, [edi + eax*1]
mov dword ptr [esi + ecx*8 + 0B74h], ebp
loc_52f6cc:
inc ebp
cmp ebp, 5
jl near ptr loc_52f604
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_52f6dd:
mov eax, 3
jmp short loc_52f6c2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
