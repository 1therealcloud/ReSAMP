.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z:near
extern unk_86b550:byte
extern unk_86b568:byte
extern unk_86b60c:byte
extern unk_86b620:byte
extern unk_86b62c:byte
extern unk_86b640:byte
extern unk_86b6e4:byte
extern unk_86b6f8:byte
public ?std_huff_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
.text segment byte public use32 'CODE'
?std_huff_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push offset unk_86b6f8
lea ebx, [esi + 058h]
push esi
mov eax, offset unk_86b6e4
call near ptr ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z
push offset unk_86b640
lea ebx, [esi + 068h]
push esi
mov eax, offset unk_86b62c
call near ptr ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z
push offset unk_86b620
lea ebx, [esi + 05Ch]
push esi
mov eax, offset unk_86b60c
call near ptr ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z
push offset unk_86b568
lea ebx, [esi + 06Ch]
push esi
mov eax, offset unk_86b550
call near ptr ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z
add esp, 020h
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
