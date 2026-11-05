.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sub_45b730:near
extern unk_858b40:byte
public sub_45bf90
.text segment byte public use32 'CODE'
sub_45bf90:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov esi, ecx
push edi
mov byte ptr [esi], 0Fh
call near ptr sub_45b730
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 0BCh]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
mov byte ptr [esi + 034h], al
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 0BCh]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
pop edi
mov byte ptr [esi + 035h], al
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
