.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a8c:byte
extern unk_859a90:byte
public _ZN9CPathFind18FindRegionForCoorsEff
public loc_44d857
public loc_44d85c
public loc_44d885
.text segment byte public use32 'CODE'
_ZN9CPathFind18FindRegionForCoorsEff:
fld dword ptr [esp + 4]
push esi
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov esi, ecx
cmp esi, 7
jl short loc_44d85c
loc_44d857:
mov esi, 7
loc_44d85c:
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 7
jl short loc_44d885
mov eax, 7
loc_44d885:
lea eax, [esi + eax*8]
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
