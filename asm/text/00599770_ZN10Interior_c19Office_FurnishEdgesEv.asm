.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii:near
extern _ZN10Interior_c23Office_PlaceEdgeFillersEiiiii:near
extern _ZN10Interior_c9AddGotoPtEiiff:near
public _ZN10Interior_c19Office_FurnishEdgesEv
public loc_599790
public loc_5997b8
public loc_5997c1
public loc_5997e9
public loc_599868
public loc_59987e
public loc_599887
public loc_59989c
public loc_5998a6
public loc_5998bc
public loc_5998c5
public loc_5998da
public loc_5998e4
public loc_5998fa
public loc_599903
public loc_599918
public loc_599922
public loc_599938
public loc_599941
public loc_599956
.text segment byte public use32 'CODE'
_ZN10Interior_c19Office_FurnishEdgesEv:
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
movzx ebx, byte ptr [eax + 3]
push edi
movzx edi, byte ptr [eax + 2]
sub edi, 3
mov ebp, 2
sub ebx, 3
cmp edi, ebp
jl short loc_5997b8
loc_599790:
push 0
push 3
push 1
push 1
push ebx
push ebp
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 1
push 1
push 2
push ebp
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
inc ebp
cmp ebp, edi
jle short loc_599790
loc_5997b8:
mov ebp, 2
cmp ebx, ebp
jl short loc_5997e9
loc_5997c1:
push 0
push 3
push 1
push 1
push ebp
push 2
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 1
push 1
push ebp
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
inc ebp
cmp ebp, ebx
jle short loc_5997c1
loc_5997e9:
push 03F000000h
push 03F000000h
push 2
push 2
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
push 0BF000000h
push 03F000000h
push ebx
push 2
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
push 03F000000h
push 0BF000000h
push 2
push edi
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
push 0BF000000h
push 0BF000000h
push ebx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c9AddGotoPtEiiff
mov eax, dword ptr [esi + 014h]
movzx ebx, byte ptr [eax + 2]
movzx edi, byte ptr [eax + 3]
movsx eax, byte ptr [eax + 5]
push 0
push 7
push 2
push 4
push 0
sub eax, 2
dec ebx
push eax
mov ecx, esi
dec edi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov ebp, 1
cmp ebx, ebp
jle short loc_59987e
loc_599868:
push 2
push 2
push 0
push ebp
push -1
mov ecx, esi
call near ptr _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii
add ebp, eax
cmp ebp, ebx
jl short loc_599868
loc_59987e:
mov ebp, 1
cmp ebx, ebp
jle short loc_59989c
loc_599887:
push 0
push 0
push edi
push ebp
push -1
mov ecx, esi
call near ptr _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii
add ebp, eax
cmp ebp, ebx
jl short loc_599887
loc_59989c:
dec edi
mov ebp, 1
cmp edi, ebp
jl short loc_5998bc
loc_5998a6:
push 1
push 1
push ebp
push 0
push -1
mov ecx, esi
call near ptr _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii
add ebp, eax
cmp ebp, edi
jle short loc_5998a6
loc_5998bc:
mov ebp, 1
cmp edi, ebp
jl short loc_5998da
loc_5998c5:
push 3
push 3
push ebp
push ebx
push -1
mov ecx, esi
call near ptr _ZN10Interior_c21Office_PlaceEdgeDesksEiiiii
add ebp, eax
cmp ebp, edi
jle short loc_5998c5
loc_5998da:
mov ebp, 1
inc edi
cmp ebx, ebp
jle short loc_5998fa
loc_5998e4:
push 2
push 2
push 0
push ebp
push -1
mov ecx, esi
call near ptr _ZN10Interior_c23Office_PlaceEdgeFillersEiiiii
add ebp, eax
cmp ebp, ebx
jl short loc_5998e4
loc_5998fa:
mov ebp, 1
cmp ebx, ebp
jle short loc_599918
loc_599903:
push 0
push 0
push edi
push ebp
push -1
mov ecx, esi
call near ptr _ZN10Interior_c23Office_PlaceEdgeFillersEiiiii
add ebp, eax
cmp ebp, ebx
jl short loc_599903
loc_599918:
dec edi
mov ebp, 1
cmp edi, ebp
jl short loc_599938
loc_599922:
push 1
push 1
push ebp
push 0
push -1
mov ecx, esi
call near ptr _ZN10Interior_c23Office_PlaceEdgeFillersEiiiii
add ebp, eax
cmp ebp, edi
jle short loc_599922
loc_599938:
mov ebp, 1
cmp edi, ebp
jl short loc_599956
loc_599941:
push 3
push 3
push ebp
push ebx
push -1
mov ecx, esi
call near ptr _ZN10Interior_c23Office_PlaceEdgeFillersEiiiii
add ebp, eax
cmp ebp, edi
jle short loc_599941
loc_599956:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
