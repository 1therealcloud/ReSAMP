.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858bf8:byte
public _packAnimationFrameRotation
.text segment byte public use32 'CODE'
_packAnimationFrameRotation:
push esi
mov esi, dword ptr [esp + 0Ch]
fld dword ptr [esi]
push edi
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov edi, dword ptr [esp + 0Ch]
mov word ptr [edi], ax
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi + 2], ax
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi + 4], ax
fld dword ptr [esi + 0Ch]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi + 6], ax
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
