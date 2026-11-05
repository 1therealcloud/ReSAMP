.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858970:byte
extern unk_858974:byte
extern unk_8e3ef8:byte
public sub_404690
public loc_4046f2
public loc_4046f6
public loc_4046fa
.text segment byte public use32 'CODE'
sub_404690:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 4]
fsub dword ptr ds:[unk_858974]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
je short loc_4046fa
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858970]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_4046fa
fld dword ptr [ecx + 0Ch]
fsub dword ptr ds:[unk_858974]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
je short loc_4046fa
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858970]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_4046fa
mov eax, dword ptr ds:[unk_8e3ef8]
test eax, eax
mov al, byte ptr [ecx + 02Ch]
je short loc_4046f2
test al, al
jne short loc_4046f6
ret
loc_4046f2:
test al, al
jne short loc_4046fa
loc_4046f6:
mov byte ptr [ecx + 02Eh], 1
loc_4046fa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
