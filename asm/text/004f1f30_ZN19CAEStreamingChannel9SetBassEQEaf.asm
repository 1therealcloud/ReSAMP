.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAEStreamingChannel__AddFX:near
extern CAEStreamingChannel__RemoveFX:near
extern GUID_All_Objects:byte
extern unk_8592d0:byte
extern unk_8cba70:byte
public _ZN19CAEStreamingChannel9SetBassEQEaf
public loc_4f1f57
public loc_4f1f66
public loc_4f1f70
public loc_4f1fd6
public loc_4f1fdd
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel9SetBassEQEaf:
sub esp, 0Ch
push ebx
mov bl, byte ptr [esp + 014h]
test bl, bl
push edi
mov edi, ecx
mov al, byte ptr [edi + 065h]
jne short loc_4f1f57
test al, al
je near ptr loc_4f1fdd
call near ptr CAEStreamingChannel__RemoveFX
pop edi
pop ebx
add esp, 0Ch
ret 8
loc_4f1f57:
test al, al
jne short loc_4f1f66
mov ecx, edi
call near ptr CAEStreamingChannel__AddFX
test al, al
je short loc_4f1fdd
loc_4f1f66:
push esi
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4f1f70:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax]
lea edx, [esp + 01Ch]
push edx
push offset unk_8592d0
push esi
push offset GUID_All_Objects
push eax
call dword ptr [ecx + 05Ch]
test eax, eax
jl short loc_4f1fd6
movsx eax, bl
lea eax, [esi + eax*2]
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + unk_8cba70]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 0Ch], eax
fld dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
lea edx, [esp + 0Ch]
push edx
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f1fd6:
inc esi
cmp esi, 2
jl short loc_4f1f70
pop esi
loc_4f1fdd:
pop edi
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
