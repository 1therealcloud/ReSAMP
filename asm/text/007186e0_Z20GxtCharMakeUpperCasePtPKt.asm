.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z20GxtCharMakeUpperCasePtPKt
public loc_7186f0
public loc_7186ff
public loc_71870a
.text segment byte public use32 'CODE'
_Z20GxtCharMakeUpperCasePtPKt:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
cmp byte ptr [esi], 0
mov edx, eax
je short loc_71870a
loc_7186f0:
mov cl, byte ptr [esi]
cmp cl, 061h
jb short loc_7186ff
cmp cl, 07Ah
ja short loc_7186ff
sub cl, 020h
loc_7186ff:
mov byte ptr [edx], cl
mov cl, byte ptr [esi + 1]
inc edx
inc esi
test cl, cl
jne short loc_7186f0
loc_71870a:
mov byte ptr [edx], 0
pop esi
ret
db 090h
.text ends
end
