.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABQBD@Z:near
extern ??0exception@@QAE@ABV0@@Z:near
extern __CxxThrowException@8:near
extern _atexit:near
extern aBadAllocation:byte
extern sub_856c90:near
extern unk_887da8:byte
extern unk_8a1ed4:byte
extern unk_c9abec:byte
extern unk_c9abf8:byte
public ?_Nomemory@std@@YAXXZ
public loc_82132f
public loc_82134e
.text segment byte public use32 'CODE'
?_Nomemory@std@@YAXXZ:
push ebp
mov ebp, esp
sub esp, 010h
test byte ptr ds:[unk_c9abf8], 1
push esi
mov esi, offset unk_887da8
jne short loc_82132f
or dword ptr ds:[unk_c9abf8], 1
lea eax, [ebp - 4]
push eax
mov ecx, offset unk_c9abec
mov dword ptr [ebp - 4], offset aBadAllocation
call near ptr ??0exception@@QAE@ABQBD@Z
push offset sub_856c90
mov dword ptr ds:[unk_c9abec], esi
call near ptr _atexit
pop ecx
loc_82132f:
push offset unk_c9abec
lea ecx, [ebp - 010h]
call near ptr ??0exception@@QAE@ABV0@@Z
push offset unk_8a1ed4
lea eax, [ebp - 010h]
push eax
mov dword ptr [ebp - 010h], esi
call near ptr __CxxThrowException@8
db 0CCh ; int3 
loc_82134e:
ret
.text ends
end
