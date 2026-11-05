.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CFont25FilterOutTokensFromStringEPt
public loc_719262
public loc_71926d
public loc_719280
public loc_719290
public loc_71929b
public loc_71929f
public loc_7192a7
.text segment byte public use32 'CODE'
_ZN5CFont25FilterOutTokensFromStringEPt:
sub esp, 0100h
push esi
mov esi, dword ptr [esp + 0108h]
mov cl, byte ptr [esi]
test cl, cl
lea eax, [esp + 4]
je short loc_71926d
push edi
lea edi, [esp + 8]
mov edx, esi
sub edx, edi
pop edi
loc_719262:
mov byte ptr [eax], cl
mov cl, byte ptr [edx + eax*1 + 1]
inc eax
test cl, cl
jne short loc_719262
loc_71926d:
mov byte ptr [eax], 0
mov cl, byte ptr [esp + 4]
xor edx, edx
test cl, cl
lea eax, [esp + 4]
je short loc_7192a7
mov edi, edi
loc_719280:
cmp cl, 07Eh
jne short loc_71929b
mov cl, byte ptr [eax + 1]
inc eax
cmp cl, 07Eh
je short loc_71929f
mov edi, edi
loc_719290:
mov cl, byte ptr [eax + 1]
inc eax
cmp cl, 07Eh
jne short loc_719290
jmp short loc_71929f
loc_71929b:
mov byte ptr [edx + esi*1], cl
inc edx
loc_71929f:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_719280
loc_7192a7:
mov byte ptr [edx + esi*1], 0
pop esi
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
